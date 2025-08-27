$repoPath = "C:\seafile\git\test"
cd $repoPath

# Check for changes
$changes = git status --porcelain
if ($changes) {
    git add .
    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    git commit -m "Auto commit from Seafile: $time"
    git push origin main
} else {
    Write-Output "No changes to commit."
}
