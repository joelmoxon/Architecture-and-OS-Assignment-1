# Define measurement parameters
$interval = 5
$duration = 60
$measurements = @()

# Request process name or PID
$processInput = Read-Host "`nEnter process name or PID"

# Find the selected process
if ($processInput -match '^\d+$') {
    $process = Get-Process -Id $processInput -ErrorAction Stop
}
else {
    $process = Get-Process -Name $processInput -ErrorAction Stop |
        Select-Object -First 1
}

# Display process information
Write-Host "`nProcess Information"
Write-Host  "-------------------"
Write-Host "Process: $($process.ProcessName)"
Write-Host "PID: $($process.Id)"

Write-Host "`nMemory Measurements"
Write-Host  "-------------------"
# Measure working set memory
for ($time = 0; $time -le $duration; $time += $interval){

    #Clear cached measurements
    $process.Refresh()

    # Convert working set memory to Mebibyte
    $memoryMiB = $process.WorkingSet64 / 1MB

    $measurements += $memoryMiB

    Write-Host ("{0} seconds, {1:F2} MiB"-f $time, $memoryMib)

    Start-Sleep -Seconds $interval
}

$averageMemoryMiB = ($measurements | Measure-Object -Average).Average
Write-Host  "-------------------"
Write-Host ("Average working set memory: {0:F2} MiB" -f $averageMemoryMiB)
Write-Host ""
