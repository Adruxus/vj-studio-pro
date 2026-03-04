param(
    [string]$ProjectRoot = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'

$buildScript = Join-Path $ProjectRoot 'godot\scripts\Build-Windows.ps1'
if (-not (Test-Path -LiteralPath $buildScript)) {
    throw "Cannot find $buildScript. Run this installer from the VFX-Pro project root or pass -ProjectRoot."
}

$confirm = Read-Host 'Godot/runtime download can exceed 250MB. Continue with one-click build/install? [Y/N]'
if ($confirm -notmatch '^(y|yes)$') {
    throw 'Install canceled by user.'
}

& powershell -ExecutionPolicy Bypass -File $buildScript -InstallGodot

$exePath = Join-Path $ProjectRoot 'godot\build\VortexGodot.exe'
if (Test-Path -LiteralPath $exePath) {
    Write-Host "Launching $exePath"
    Start-Process $exePath
} else {
    throw 'Desktop executable was not found after build.'
}
