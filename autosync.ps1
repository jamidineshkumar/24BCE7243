while ($true) {
    $status = git status --porcelain
    if ($status) {
        git add .
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        git commit -m "Auto-sync: $timestamp"
        git push origin main
        Write-Host "Pushed changes at $timestamp" -ForegroundColor Green
    }
    Start-Sleep -Seconds 30
}
