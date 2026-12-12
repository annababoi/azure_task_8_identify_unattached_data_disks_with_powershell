$disks = Get-AzDisk -ResourceGroupName 'mate-azure-task-5'

$unattachedDisks = $disks | Where-Object {
    $_.DiskState -eq 'Unattached'
}

$unattachedDisks | ConvertTo-Json -AsArray -Depth 10 | Out-File -Path result.json
