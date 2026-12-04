# Define measurement parameters
$interval = 5
$duration = 60
$measurements = @()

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

# Display process information
Write-Host "Process: $($process.ProcessName)"
Write-Host "PID: $($process.Id)"

# Measure working set memory
for ($time = 0; $time -le $duration; $time += $interval){

    #Clear cached measurements
    $process.Refresh()

    # Convert working set memory to Mebibyte
    $memoryMiB = $process.WorkingSet64 / 1MB

    $measurements += $memoryMiB

    Write-Host "$time seconds, $memoryMib MiB"

    Start-Sleep -Seconds $interval
}

$averageMemoryMiB = ($measurements | Measure-Object -Average).Average
Write-Host "Average working set memory: $averageMemoryMiB"

