$LogDir = "C:\Logs"
if (-Not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir }

$LogFile = "$LogDir\CPU_Usage.txt"

while ($true) {
    $cpu = Get-Counter '\Processor(_Total)\% Processor Time'
    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $entry = "$time - CPU Usage: $($cpu.CounterSamples.CookedValue)%"
    Add-Content -Path $LogFile -Value $entry
    Start-Sleep -Seconds 5
}