param(
    [switch]$NoVenv,
    [switch]$SkipSetup,
    [string]$Branch = 'main'
)

$ErrorActionPreference = 'Stop'

$installerUrl = 'https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.ps1'
$installerPath = Join-Path $env:TEMP 'hermes-agent-official-install.ps1'

Write-Host 'Downloading the official Hermes Agent installer...'
Invoke-WebRequest -UseBasicParsing -Uri $installerUrl -OutFile $installerPath

Write-Host 'Running the official Hermes Agent installer...'
$pwsh = (Get-Command powershell.exe -ErrorAction SilentlyContinue).Source
if (-not $pwsh) {
    $pwsh = 'powershell.exe'
}

& $pwsh -NoProfile -ExecutionPolicy Bypass -File $installerPath @PSBoundParameters
exit $LASTEXITCODE
