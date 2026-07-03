<#
  keyboard-setup / setup.ps1
  Installs dual-key-remap and applies my Caps Lock = Esc (tap) / Ctrl (hold) mapping.
  Usage:  powershell -ExecutionPolicy Bypass -File .\setup.ps1
  Tool:   https://github.com/ililim/dual-key-remap
#>

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$version = "v0.11"
$dir     = "$env:LOCALAPPDATA\dual-key-remap"
$exe     = "$dir\dual-key-remap.exe"
$zip     = "$dir\dkr.zip"
$url     = "https://github.com/ililim/dual-key-remap/releases/download/$version/dual-key-remap-$version.zip"
$myCfg   = Join-Path $PSScriptRoot "config.txt"

New-Item -ItemType Directory -Force -Path $dir | Out-Null

# 1) Download + extract the tool (skip if the exe already exists)
if (-not (Test-Path $exe)) {
    Write-Host "Downloading dual-key-remap $version..."
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
    Expand-Archive -Path $zip -DestinationPath $dir -Force
    Remove-Item $zip -ErrorAction SilentlyContinue
} else {
    Write-Host "dual-key-remap already present, reusing it."
}

# 2) Apply my config
Copy-Item $myCfg (Join-Path $dir "config.txt") -Force
Write-Host "Applied config.txt (Caps: tap=Esc, hold=Ctrl)."

# 3) (Re)start it now
Get-Process dual-key-remap -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Process -FilePath $exe -WorkingDirectory $dir -WindowStyle Hidden
Start-Sleep -Milliseconds 800
if (Get-Process dual-key-remap -ErrorAction SilentlyContinue) {
    Write-Host "Running now. Tap Caps = Esc, hold Caps+key = Ctrl+key."
} else {
    Write-Warning "Process did not stay running. Check antivirus/EDR - corporate machines may block keyboard hooks."
}

# 4) Autostart at login (non-elevated Startup shortcut; works without admin)
$startup = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut((Join-Path $startup "dual-key-remap.lnk"))
$sc.TargetPath = $exe
$sc.WorkingDirectory = $dir
$sc.WindowStyle = 7
$sc.Save()
Write-Host "Autostart added (Startup shortcut)."

Write-Host ""
Write-Host "Done. For remapping inside ELEVATED windows (Task Manager, regedit),"
Write-Host "run '$dir\add-to-startup.bat' as Administrator once, then delete the Startup shortcut."
