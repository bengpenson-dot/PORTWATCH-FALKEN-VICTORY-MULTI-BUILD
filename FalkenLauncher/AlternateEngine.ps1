# Windows PowerShell 5.1. Separate native build and launch for the bundled engines.
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][ValidateSet('lite-low','lite-standard','darner')][string]$Engine,
    [Parameter(Mandatory=$true)][ValidateSet('Build','Launch')][string]$Action,
    [string]$GameExe,
    [switch]$UltraLowRam
)
$ErrorActionPreference = 'Stop'
try {
    $base = Join-Path (Split-Path -Parent $PSScriptRoot) 'Builds'
    if ($Engine -eq 'darner') {
        $root = Join-Path $base 'Darner'
        $package = 'darner'
        $native = 'Play-Darner.cmd'
        $prefix = 'DARNER'
        $namespace = 'Darner'
    } else {
        $root = Join-Path $base 'VIctory-LITE'
        $package = 'victory'
        $native = if ($Engine -eq 'lite-low') { 'Play-4GB-VRAM.cmd' } else { 'Play-VIctory.cmd' }
        $prefix = 'VICTORY'
        $namespace = 'VIctory-LITE'
    }
    $manifest = Join-Path $root 'Cargo.toml'
    $target = Join-Path $root 'target'
    $runner = Join-Path $target ('release\' + $package + '.exe')
    if (-not (Test-Path -LiteralPath $manifest -PathType Leaf)) { throw "Missing source manifest: $manifest" }
    Set-Location -LiteralPath $root
    Write-Host ('FALKEN UNIVERSAL | ' + $Engine.ToUpperInvariant() + ' | ' + $Action) -ForegroundColor Magenta
    if ($Action -eq 'Build') {
        $cargo = Get-Command cargo.exe -ErrorAction SilentlyContinue
        if (-not $cargo) { throw 'Install Rust via rustup and Visual Studio C++ Build Tools with Windows SDK.' }
        # Explicit local target directory avoids replacing another workspace's executable.
        & $cargo.Source build --release --locked -p $package --target-dir $target
        $rc = $LASTEXITCODE
        if ($rc -ne 0) { throw "Cargo exited with code $rc. Review the errors above." }
        if (-not (Test-Path -LiteralPath $runner -PathType Leaf)) { throw "Build did not produce $runner" }
        Write-Host "[OK] Built $runner" -ForegroundColor Green
        Write-Host 'Close this console and click Refresh build status in Falken.'
        return
    }
    if (-not (Test-Path -LiteralPath $runner -PathType Leaf)) { throw "Build this engine first: $runner" }
    if (-not $GameExe -or -not (Test-Path -LiteralPath $GameExe -PathType Leaf) -or (Split-Path -Leaf $GameExe) -ine 'game_scarlett_master.exe') { throw 'Select an existing game_scarlett_master.exe in the launcher.' }
    $gameDir = Split-Path -Parent ([IO.Path]::GetFullPath($GameExe))
    # Native batch scripts expand paths with CMD; avoid characters that can be reinterpreted there.
    if ($gameDir -match '[%\r\n"&|<>^]' -or $root -match '[%\r\n"&|<>^]') { throw 'The game or engine folder contains CMD special characters. Move it to a normal path (spaces are supported).'}
    $dataRoot = Join-Path (Join-Path $env:LOCALAPPDATA 'FalkenVictoryLauncher\Engines') $namespace
    $cache = Join-Path $dataRoot 'cache'
    $data = Join-Path $dataRoot 'data'
    New-Item -ItemType Directory -Force -Path $cache,$data | Out-Null
    [Environment]::SetEnvironmentVariable(($prefix + '_GAME_DIR'), $gameDir, 'Process')
    [Environment]::SetEnvironmentVariable(($prefix + '_CACHE_DIR'), $cache, 'Process')
    [Environment]::SetEnvironmentVariable(($prefix + '_DATA_DIR'), $data, 'Process')
    if ($Engine -eq 'darner') { $env:DARNER_HOME = $dataRoot }
    # Ensure the bundled native launcher cannot prefer an unrelated root-level executable.
    if ($Engine -eq 'darner') { $shadow = @('darner-3d-rtx-pareto-residency.exe') }
    else { $shadow = @('victory-3d-rtx-pareto-residency.exe','victory.exe') }
    foreach ($name in $shadow) {
        if (Test-Path -LiteralPath (Join-Path $root $name) -PathType Leaf) { throw "Unexpected root executable $name. Keep only the compiled target\release runtime in this bundled engine." }
    }
    $nativePath = Join-Path $root $native
    if (-not (Test-Path -LiteralPath $nativePath -PathType Leaf)) { throw "Missing native script: $nativePath" }
    Write-Host "Game: $GameExe"
    Write-Host "Engine: $runner"
    Write-Host "Cache: $cache"
    if ($Engine -eq 'lite-low' -and $UltraLowRam) { & $nativePath '8gb' }
    else { & $nativePath }
    $rc = $LASTEXITCODE
    if ($rc -ne 0) { throw "Native engine exited with code $rc." }
    Write-Host '[OK] Native engine exited.' -ForegroundColor Green
} catch {
    Write-Host ('[FAILED] ' + $_.Exception.Message) -ForegroundColor Red
    Write-Host 'Review the console above, then close this window.'
}
