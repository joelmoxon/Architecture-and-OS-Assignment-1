# Find the Microsoft Word process
$process = Get-Process -Name WINWORD -ErrorAction Stop |
    Select-Object -First 1

# Display process information
Write-Host "Process: $($process.ProcessName)"
Write-Host "PID: $($process.Id)"
Write-Host "Working set memory: $($process.WorkingSet64) bytes"