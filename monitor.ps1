while ($true) {
    $container = docker ps -a --filter "name=myapp" --format "{{.Status}}"
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    if ($container -match "Exited") {
        $message = "$timestamp - Container down! Restarting..."
        Write-Host $message
        Add-Content -Path monitor.log -Value $message
        docker start myapp
    } elseif ($container -match "Up") {
        $message = "$timestamp - Container running fine"
        Write-Host $message
        Add-Content -Path monitor.log -Value $message
    } else {
        $message = "$timestamp - Container not found"
        Write-Host $message
        Add-Content -Path monitor.log -Value $message
    }

    Start-Sleep -Seconds 5
}