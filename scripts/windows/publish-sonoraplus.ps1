param(
    [Parameter(Mandatory)][string]$PackageDirectory,
    [Parameter(Mandatory)][string]$NotesPath
)
$ErrorActionPreference = 'Stop'
$repo = 'https://api.github.com/repos/Claud10s/sonoraPLUS'
$package = (Resolve-Path -LiteralPath $PackageDirectory).Path
$manifest = Get-Content -Raw -LiteralPath (Join-Path $package 'manifest.json') | ConvertFrom-Json
if ($manifest.version -notmatch '^\d+\.\d+\.\d+$' -or $manifest.commit -notmatch '^[0-9a-f]{40}$') {
    throw 'Invalid release version or commit.'
}
$tag = 'sonora-plus-' + $manifest.version
$notes = Get-Content -Raw -LiteralPath $NotesPath
foreach ($entry in $manifest.assets) {
    if ($entry.name -notin @('SonoraPLUS.exe', 'SonoraPLUS-Windows-x64.zip')) { throw 'Unexpected asset name.' }
    $file = Get-Item -LiteralPath (Join-Path $package $entry.name)
    if ($file.Length -ne $entry.size -or (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant() -ne $entry.sha256) {
        throw "Local asset verification failed: $($entry.name)"
    }
}
$credentialInput = @('protocol=https', 'host=github.com', 'path=Claud10s/sonoraPLUS.git', '', '') -join [char]10
$credentialLines = $credentialInput | git credential fill
if ($LASTEXITCODE -ne 0) { throw 'GitHub authentication failed.' }
$credential = @{}
foreach ($entry in $credentialLines) {
    $pair = $entry -split '=', 2
    if ($pair.Length -eq 2) { $credential[$pair[0]] = $pair[1] }
}
if (-not $credential.password) { throw 'GitHub credentials are unavailable.' }
$headers = @{
    Authorization = 'Bearer ' + $credential.password
    Accept = 'application/vnd.github+json'
    'User-Agent' = 'SonoraPLUS-release'
    'X-GitHub-Api-Version' = '2022-11-28'
}
try {
    $remoteCommit = Invoke-RestMethod -Uri "$repo/commits/$($manifest.commit)" -Headers $headers
    if ($remoteCommit.sha -ne $manifest.commit) { throw 'The source commit is not available on GitHub.' }
    $releases = Invoke-RestMethod -Uri "$repo/releases?per_page=100" -Headers $headers
    $release = $releases | Where-Object tag_name -eq $tag | Select-Object -First 1
    if (-not $release) {
        $body = @{
            tag_name=$tag; target_commitish=$manifest.commit
            name="sonoraPLUS $($manifest.version) - Windows x64"
            body=$notes; draft=$true; prerelease=$false; make_latest='false'
        } | ConvertTo-Json
        $release = Invoke-RestMethod -Method Post -Uri "$repo/releases" -Headers $headers -ContentType 'application/json; charset=utf-8' -Body ([Text.Encoding]::UTF8.GetBytes($body))
    }
    if ($release.target_commitish -ne $manifest.commit) { throw 'Existing release refers to a different commit.' }
    $uploadBase = ($release.upload_url -split '\{')[0]
    if (([uri]$uploadBase).Host -ne 'uploads.github.com') { throw 'Unexpected upload host.' }
    foreach ($name in @('SonoraPLUS.exe', 'SonoraPLUS-Windows-x64.zip', 'manifest.json', 'SHA256SUMS')) {
        $file = Get-Item -LiteralPath (Join-Path $package $name)
        $expected = 'sha256:' + (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        $assets = Invoke-RestMethod -Uri $release.assets_url -Headers $headers
        $asset = $assets | Where-Object name -eq $name | Select-Object -First 1
        if (-not $asset) {
            $asset = Invoke-RestMethod -Method Post -Uri ($uploadBase + '?name=' + [uri]::EscapeDataString($name)) -Headers $headers -ContentType 'application/octet-stream' -InFile $file.FullName -TimeoutSec 600
        }
        if ($asset.state -ne 'uploaded' -or $asset.size -ne $file.Length -or $asset.digest -ne $expected) {
            throw "Uploaded asset verification failed: $name"
        }
        Write-Output "Verified upload: $name"
    }
    if ($release.draft) {
        $release = Invoke-RestMethod -Method Patch -Uri "$repo/releases/$($release.id)" -Headers $headers -ContentType 'application/json' -Body (@{draft=$false; make_latest='true'} | ConvertTo-Json)
    }
    $latest = Invoke-RestMethod -Uri "$repo/releases/latest" -Headers $headers
    if ($latest.tag_name -ne $tag -or $latest.draft) { throw 'The release is not the latest public version.' }
    $latest | Select-Object html_url,tag_name,@{Name='assets';Expression={$_.assets | Select-Object name,size,digest,browser_download_url}} | ConvertTo-Json -Depth 5
} finally {
    $headers.Clear()
    $credential.Clear()
    Remove-Variable credentialLines -ErrorAction SilentlyContinue
}
