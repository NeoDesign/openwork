param(
  [string]$RepoRoot = "D:\openwork"
)

$ErrorActionPreference = "Stop"

$ForgeDir = Join-Path $PSScriptRoot "."
$PublicForgeDir = Join-Path $RepoRoot "apps\app\public\forge-brand"
$DesktopForgeDir = Join-Path $RepoRoot "apps\desktop\resources\icons\forge-brand"
$BrandThemeFile = Join-Path $RepoRoot "apps\app\src\react-app\domains\cloud\brand-theme.tsx"

New-Item -ItemType Directory -Path $PublicForgeDir -Force | Out-Null

# 1. Sidebar-Mark-Derivat nach apps/app/public/forge-brand kopieren
Copy-Item -Path (Join-Path $ForgeDir "forge-sidebar-mark.svg") -Destination (Join-Path $PublicForgeDir "forge-sidebar-mark.svg") -Force

# 2. Näheres Porträt nach apps/app/public/forge-brand kopieren (falls im Desktop-Forge-Ordner vorhanden)
$PortraitSource = Join-Path $DesktopForgeDir "forge-portrait-close.png"
if (Test-Path $PortraitSource) {
  Copy-Item -Path $PortraitSource -Destination (Join-Path $PublicForgeDir "forge-portrait-close.png") -Force
}

Write-Host "Forge-Assets synchronisiert nach: $PublicForgeDir" -ForegroundColor Green
Write-Host "Prüfe nun brand-theme.tsx unter: $BrandThemeFile" -ForegroundColor Yellow
