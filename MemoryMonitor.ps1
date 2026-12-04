# Define measurement parameters (seconds)
$interval = 5
$duration = 15
$measurements = @()

# Request process name or PID
$processInput = Read-Host "`nEnter process name or PID"

# Find the selected process using either PID or process name
try{
    if ($processInput -match '^\d+$') {
        $process = Get-Process -Id $processInput -ErrorAction Stop
    }
    else {
        $process = Get-Process -Name $processInput -ErrorAction Stop |
            Select-Object -First 1
    }
}
catch {
    Write-Host "Unable to access the selected process."
    return
}

# Display process information
Write-Host "`nProcess Information"
Write-Host  "-------------------"
Write-Host "Process: $($process.ProcessName)"
Write-Host "PID: $($process.Id)"

Write-Host "`nWorking Set Memory Measurements"
Write-Host  "-------------------"

# Measure working set memory
for ($time = 0; $time -le $duration; $time += $interval) {

    try {
        #Clear cached measurements
        $process.Refresh()

        # Check whether the process has terminated
        if ($process.HasExited) {
            Write-Host "The selected process has terminated. Monitoring stopped"
            return
        }

        # Convert working set memory to Mebibytes
        $memoryMiB = $process.WorkingSet64 / 1MB

    }
    catch {
        Write-Host "Unable to access the selected process. Monitoring stopped"
        return
    }

    # Store measurement
    $measurements += $memoryMiB

    Write-Host ("{0} seconds: {1:F2} MiB"-f $time, $memoryMib)

    # Wait until the next sampling interval
    Start-Sleep -Seconds $interval
}

# Calculate and display average working set memory
$averageMemoryMiB = ($measurements | Measure-Object -Average).Average
Write-Host  "-------------------"
Write-Host ("Average working set memory: {0:F2} MiB" -f $averageMemoryMiB)
Write-Host ""
