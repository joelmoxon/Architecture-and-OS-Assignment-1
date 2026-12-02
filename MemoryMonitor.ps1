# Request process name or PID
$processInput = Read-Host "Enter process name or PID"

# Find the selected process
if ($processInput -match '^\d+$') {
    $process = Get-Process -Id $processInput -ErrorAction Stop
}
else {
    $process = Get-Process -Name $processInput -ErrorAction Stop |
        Select-Object -First 1
}

$process = Get-Process -Name WINWORD -ErrorAction Stop |
    Select-Object -First 1

# Convert working set memory to Mebibyte
$memoryMiB = $process.WorkingSet64 / 1MB

# Display process information
Write-Host "Process: $($process.ProcessName)"
Write-Host "PID: $($process.Id)"
Write-Host ("Working set memory: {0:F2} MiB" -f $memoryMiB)