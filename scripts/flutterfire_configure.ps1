# Requires: Node.js (npm), Dart SDK, Flutter.
# Use firebase.cmd on Windows if PowerShell blocks firebase.ps1 (execution policy).

$ErrorActionPreference = "Stop"
$env:Path = "$env:APPDATA\npm;$env:Path"

$FirebaseExe = "$env:APPDATA\npm\firebase.cmd"
if (-not (Test-Path $FirebaseExe)) {
  Write-Host "Installing firebase-tools globally..."
  npm install -g firebase-tools
}

Set-Location (Split-Path -Parent $PSScriptRoot)

& $FirebaseExe projects:list 2>$null
if ($LASTEXITCODE -ne 0) {
  Write-Host "Run: firebase.cmd login"
  & $FirebaseExe login
}

dart pub global activate flutterfire_cli

dart pub global run flutterfire_cli:flutterfire configure `
  --project=gestion-vv `
  --platforms=android,ios `
  --yes `
  --android-package-name=com.gestionviviendavacacional.gestionapp `
  --ios-bundle-id=com.gestion.gestionapp

Write-Host "Optional: refresh iOS plist with:"
Write-Host "  firebase.cmd apps:sdkconfig IOS 1:64156581942:ios:a7460c94705982e33fd897 -o ios/Runner/GoogleService-Info.plist --project gestion-vv"
Write-Host "Done. Rebuild: flutter clean; flutter pub get"
