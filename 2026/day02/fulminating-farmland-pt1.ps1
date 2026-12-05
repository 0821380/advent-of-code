$robotPath = Get-Content ./robotPath.txt
$robotProgram = Get-Content ./robotProgram.txt

$waypoints = @()
$lastMatched = 0
$i = 1
$step = 0

for ($p = 0; $p -lt $robotProgram.Length; $p++) 
{
    while ($true)
    {
        $step++
        Write-host "Walking path: $($robotPath[$i]) | RobotProgram: $($robotProgram[$p])"
    
        if ($robotPath[$i] -eq $robotProgram[$p])
        {
            $waypoint = $step - $lastMatched
            $lastMatched = $step
            $waypoints += $waypoint
            Write-Host "MATCHED: Walking path: $($robotPath[$i]) at RobotProgram: $($robotProgram[$p]) on step $($step)"  -ForegroundColor Green          
            $i++
            if($i -ge $robotPath.Length){$i = 0}
            break
        }
        $i++
        if($i -ge $robotPath.Length){$i = 0}
    }
    #pause
}

Write-Host "Waypoints: $waypoints"
Write-Host "Distance Travled: $($($waypoints | Measure-Object -Sum).Sum)"
Write-Host "Matched: $i"
Write-Host "Steps: $step"