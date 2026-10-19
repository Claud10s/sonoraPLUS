//! Checks the independent Spotify lyrics account without starting music playback.
use std::time::Duration;

use anyhow::{Context as _, Result, ensure};
use music::spotify::SpotifyLyrics;
use music::{Lyrics, LyricsProvider, LyricsQuery};

#[tokio::main]
async fn main() -> Result<()> {
    rustls::crypto::ring::default_provider()
        .install_default()
        .ok();
    let mut args: Vec<String> = std::env::args().skip(1).collect();
    let login = args.first().is_some_and(|arg| arg == "--login");
    if login {
        args.remove(0);
    }
    ensure!(
        args.len() == 3,
        "usage: spotify-lyrics-check [--login] <title> <artist> <duration-seconds>"
    );
    let seconds: u64 = args[2].parse().context("cannot read duration in seconds")?;
    let provider = SpotifyLyrics::from_env();
    if login {
        println!("Authorize the independent lyrics account in your browser (three minute limit).");
        provider
            .connect_account()
            .await
            .context("independent Spotify authorization failed")?;
        println!("Independent account authorization succeeded.");
    }
    ensure!(
        provider.account_stored() == Some(true),
        "no independent account is saved; run again with --login"
    );
    let query = LyricsQuery {
        title: args[0].clone(),
        artist: args[1].clone(),
        album: None,
        duration: Duration::from_secs(seconds),
        track: None,
    };
    let hits = tokio::time::timeout(Duration::from_secs(60), provider.search(&query))
        .await
        .context("Spotify lyrics lookup timed out")?
        .context("Spotify session, catalog search or lyrics request failed")?;
    let hits = music::lyrics::rank(&query, hits);
    ensure!(
        !hits.is_empty(),
        "Spotify returned no matching lyrics; this does not prove the account lacks access"
    );
    for hit in hits {
        let kind = match &hit.lyrics {
            Lyrics::Synced { .. } => "synchronized",
            _ => "plain",
        };
        println!("Verified Spotify lyrics response: {kind}");
    }
    Ok(())
}
