$robotPath = Get-Content ~/git/advent-of-code/2026/day02/robotPath.txt
#$robotProgram = Get-Content ~/git/advent-of-code/2026/day02/input.txt
$robotProgram = Get-Content ~/git/advent-of-code/2026/day02/example-input.txt
$distance = @()
$currentPath = ""
$matched = 0
$stepcounter = 0


for ($p = 0; $p -lt $robotPath.Length; $p++) 
{
    $stepcounter++
    $currentPath += $robotPath[$p]
    Write-host "Walking path: $p $currentPath"
    
    for ($i = 0; $i -lt $robotProgram.Length; $i++) {
        
        if($robotPath[$p] -eq $robotProgram[$i])
        {
            Write-Host "RobotProgram: $($robotProgram[$i]) at index $p"  -ForegroundColor Green          
            $matched ++        
            $distance += $p
            $stepcounter = 0
            break
        }    
    }
    
}


Write-Host "Distance: $distance"
Write-Host "Matched: $matched"
$matched / $robotProgram.Length