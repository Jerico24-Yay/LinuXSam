$Computers = Get-Content -Path "computers.txt"
$LogFile = "ping_results.log"

"" | Out-File -FilePath $LogFile

foreach ($computer in $Computers) {
    $time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    if (Test-Connection -ComputerName $computer -Count 1 -Quiet) {
        "$time - $computer is reachable" | Out-File -FilePath $LogFile -Append
        Write-Output "$time - $computer is reachable"
    } else {
        "$time - $computer is NOT reachable" | Out-File -FilePath $LogFile -Append
        Write-Output "$time - $computer is NOT reachable"
    }
}