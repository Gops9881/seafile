$folderToWatch = "C:\Users\YourName\Seafile\My Libraries\AutoGitLibrary"
$scriptToRun = "$folderToWatch\auto-commit.ps1"

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $folderToWatch
$watcher.IncludeSubdirectories = $true
$watcher.NotifyFilter = [System.IO.NotifyFilters]'FileName, LastWrite'
$watcher.EnableRaisingEvents = $true

# Actions on file changes
Register-ObjectEvent $watcher "Changed" -Action {
    Start-Process powershell -ArgumentList "-ExecutionPolicy Bypass -File `"$scriptToRun`""
}

Register-ObjectEvent $watcher "Created" -Action {
    Start-Process powershell -ArgumentList "-ExecutionPolicy Bypass -File `"$scriptToRun`""
}

Write-Host "Watching for changes in $folderToWatch. Press Ctrl+C to exit."

# Keep the script alive
while ($true) {
    Start-Sleep -Seconds 5
}
