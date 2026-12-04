param([string]$OutputDirectory)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
Push-Location $root
try {
    $metadata = cargo metadata --locked --offline --no-deps --format-version 1 | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0) { throw 'Cannot read Cargo metadata.' }
    $version = ($metadata.packages | Where-Object name -eq 'sonora').version
    $commit = git rev-parse HEAD
    if ($LASTEXITCODE -ne 0) { throw 'Cannot read the source commit.' }
    $changes = git status --porcelain --untracked-files=normal
    if ($changes) { throw 'Commit source changes before packaging a release.' }
    $binary = Join-Path $root 'target/release/sonora.exe'
    $binaryVersion = (Get-Item -LiteralPath $binary).VersionInfo.ProductVersion
    if ($binaryVersion -ne $version) { throw "Executable version $binaryVersion differs from $version." }
    $reader = [System.IO.BinaryReader]::new([System.IO.File]::OpenRead($binary))
    try {
        if ($reader.ReadUInt16() -ne 0x5A4D) { throw 'The executable has no DOS header.' }
        $reader.BaseStream.Position = 0x3C
        $peOffset = $reader.ReadInt32()
        $reader.BaseStream.Position = $peOffset
        if ($reader.ReadUInt32() -ne 0x4550 -or $reader.ReadUInt16() -ne 0x8664) {
            throw 'The executable is not a Windows x64 PE file.'
        }
        $reader.BaseStream.Position = $peOffset + 24 + 68
        if ($reader.ReadUInt16() -ne 2) { throw 'The executable is not configured to run without a console.' }
    } finally {
        $reader.Dispose()
    }
    if (-not $OutputDirectory) { $OutputDirectory = Join-Path $root "target/sonoraplus-$version" }
    if (Test-Path -LiteralPath $OutputDirectory) { throw 'Use a new output directory to preserve previous packages.' }
    $output = New-Item -ItemType Directory -Path $OutputDirectory
    $bundle = New-Item -ItemType Directory -Path (Join-Path $output 'bundle')
    Copy-Item -LiteralPath $binary -Destination (Join-Path $output 'SonoraPLUS.exe')
    Copy-Item -LiteralPath $binary -Destination (Join-Path $bundle 'SonoraPLUS.exe')
    Copy-Item -LiteralPath 'COPYING','docs/THIRD-PARTY.md','docs/lyrics-library.md' -Destination $bundle
    $licenses = New-Item -ItemType Directory -Path (Join-Path $bundle 'licenses')
    Copy-Item -LiteralPath 'assets/fonts/LICENSE.txt' -Destination (Join-Path $licenses 'LICENSE.Inter')
    Copy-Item -LiteralPath 'assets/icons/LICENSE' -Destination (Join-Path $licenses 'LICENSE.icons')
    Get-ChildItem 'assets/icons/*/LICENSE' | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $licenses ('LICENSE.' + $_.Directory.Name))
    }
    Compress-Archive -Path (Join-Path $bundle '*') -DestinationPath (Join-Path $output 'SonoraPLUS-Windows-x64.zip')
    $assets = @('SonoraPLUS.exe', 'SonoraPLUS-Windows-x64.zip') | ForEach-Object {
        $file = Get-Item -LiteralPath (Join-Path $output $_)
        [pscustomobject]@{name=$file.Name; size=$file.Length; sha256=(Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()}
    }
    [pscustomobject]@{version=$version; commit=$commit; target='x86_64-pc-windows-msvc'; assets=$assets} |
        ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $output 'manifest.json') -Encoding utf8
    @($assets | ForEach-Object { "$($_.sha256)  $($_.name)" }) +
        @("$((Get-FileHash -LiteralPath (Join-Path $output 'manifest.json') -Algorithm SHA256).Hash.ToLowerInvariant())  manifest.json") |
        Set-Content -LiteralPath (Join-Path $output 'SHA256SUMS') -Encoding ascii
    Write-Output "Package ready: $($output.FullName)"
} finally {
    Pop-Location
}
