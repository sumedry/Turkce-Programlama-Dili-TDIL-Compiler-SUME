Add-Type -AssemblyName System.Drawing

$baseDir = (Get-Item .).FullName
$pngPath = Join-Path $baseDir "src\sume_logo.png"
$icoPath = Join-Path $baseDir "src\sume_logo.ico"

# Convert PNG to ICO
$img = [System.Drawing.Image]::FromFile($pngPath)
$bitmap = New-Object System.Drawing.Bitmap($img, 64, 64)
$hicon = $bitmap.GetHicon()
$icon = [System.Drawing.Icon]::FromHandle($hicon)

$fs = New-Object System.IO.FileStream($icoPath, [System.IO.FileMode]::Create)
$icon.Save($fs)
$fs.Close()
$bitmap.Dispose()
$img.Dispose()

# Create Shortcut on Desktop
$WshShell = New-Object -comObject WScript.Shell
$DesktopPath = [Environment]::GetFolderPath("Desktop")
$ShortcutStr = Join-Path $DesktopPath "SUME IDE.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutStr)
$Shortcut.TargetPath = Join-Path $baseDir "build\bin\SUME.exe"
$Shortcut.WorkingDirectory = $baseDir
$Shortcut.IconLocation = $icoPath
$Shortcut.Save()

Write-Host "Basarili!"
