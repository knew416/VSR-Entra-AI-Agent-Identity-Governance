[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$InventoryPath,
    [string]$OutputPath = "./local-output/GovernanceReport.csv",
    [string]$SimulateMissingOwner
)
$ErrorActionPreference = "Stop"
$rows = @(Import-Csv -Path $InventoryPath)
if ($SimulateMissingOwner -and @($rows | Where-Object AgentName -eq $SimulateMissingOwner).Count -ne 1) {
    throw "Simulation requires exactly one matching agent name."
}
$report = foreach ($a in $rows) {
    $count = 0
    if (-not [int]::TryParse($a.OwnerCount, [ref]$count) -or $count -lt 0) { throw "Invalid OwnerCount for $($a.AgentName)" }
    $enabled = $false
    if (-not [bool]::TryParse($a.Enabled, [ref]$enabled)) { throw "Invalid Enabled for $($a.AgentName)" }
    $simulated = $SimulateMissingOwner -and $a.AgentName -eq $SimulateMissingOwner
    if ($simulated) { $count = 0 }
    $flags = @()
    if ($count -eq 0) { $flags += "Missing Owner" }
    if (-not $enabled) { $flags += "Disabled Identity - lifecycle review" }
    [PSCustomObject]@{
        AgentName = $a.AgentName
        Enabled = $enabled
        OwnerCount = $count
        EvidenceType = if ($simulated) { "Simulated" } else { "Input inventory" }
        GovernanceFlags = if ($flags.Count) { $flags -join "; " } else { "None detected by these checks" }
    }
}
$parent = Split-Path -Parent $OutputPath
if ($parent) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }
if ($rows.Count -eq 0) {
    '"AgentName","Enabled","OwnerCount","EvidenceType","GovernanceFlags"' | Set-Content -Path $OutputPath
} else { $report | Export-Csv -Path $OutputPath -NoTypeInformation }
$report | Format-Table -AutoSize
