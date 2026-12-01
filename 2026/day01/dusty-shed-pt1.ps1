#
$ids = Get-Content ./input.txt
#$ids = Get-Content ./example-input.txt

$results = @()

foreach($id in $ids)
{
    $results += [PSCustomObject]@{
        id = [int32]$id
    }
}


$common_ids = $results | Group-Object -Property id -NoElement | Sort-Object -Property count -Descending

[int]$final_result = [int]$common_ids[0].Name * [int]$common_ids[1].Name * [int]$common_ids[2].Name

$final_result

