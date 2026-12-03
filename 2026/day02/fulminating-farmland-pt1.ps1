$robotPath = Get-Content ~/git/advent-of-code/2026/day02/robotPath.txt
$robotProgram = Get-Content ~/git/advent-of-code/2026/day02/robotProgram.txt

$waypoints = @()
$currentPath = ""
$currentProg = ""
$lastMatched = 0
$i = 0

for ($p = 1; $p -lt $robotPath.Length; $p++) 
{
    if($i -ge $robotProgram.Length)
    {
        break
    }
    $currentPath += $robotPath[$p]
    $currentProg += $robotProgram[$i]
    Write-host "Walking path: $currentPath"
    Write-host "RobotProgram: $currentProg"#$($robotProgram[$i])"
    
        if($robotPath[$p] -eq $robotProgram[$i])
        {
            Write-Host "RobotProgram: $($robotProgram[$i]) at index $i"  -ForegroundColor Green          
            $waypoints += $($p - $lastMatched)
            $lastMatched = $p
            $i++
        } 
        #pause
}

Write-Host "Waypoints: $waypoints"
Write-Host "Distance Travled: $($($waypoints | Measure-Object -Sum).Sum)"
Write-Host "Matched: $i"