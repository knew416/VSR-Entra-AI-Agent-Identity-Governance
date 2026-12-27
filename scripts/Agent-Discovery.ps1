# Read-only agent inventory. Connect-MgGraph first using the scopes in README.
[CmdletBinding()]
param([string]$OutputPath = "./local-output/AgentInventory.csv")
$ErrorActionPreference = "Stop"
if (-not (Get-MgContext)) { throw "Connect to Microsoft Graph first." }
function Get-GraphPages([string]$Uri) {
    while ($Uri) {
        $page = Invoke-MgGraphRequest -Method GET -Uri $Uri -ErrorAction Stop
        foreach ($item in $page.value) { $item }
        $Uri = $page.'@odata.nextLink'
    }
}
$agents = @(Get-GraphPages 'https://graph.microsoft.com/beta/servicePrincipals/microsoft.graph.agentIdentity?$select=id,appId,displayName,accountEnabled,agentIdentityBlueprintId')
$inventory = foreach ($a in $agents) {
    $owners = @(Get-GraphPages "https://graph.microsoft.com/beta/servicePrincipals/$($a.id)/microsoft.graph.agentIdentity/owners")
    [PSCustomObject]@{
        AgentName = $a.displayName
        Enabled = $a.accountEnabled
        ObjectID = $a.id
        ApplicationID = $a.appId
        BlueprintID = $a.agentIdentityBlueprintId
        OwnerCount = $owners.Count
    }
}
$parent = Split-Path -Parent $OutputPath
if ($parent) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }
if ($agents.Count -eq 0) {
    '"AgentName","Enabled","ObjectID","ApplicationID","BlueprintID","OwnerCount"' | Set-Content -Path $OutputPath
} else { $inventory | Export-Csv -Path $OutputPath -NoTypeInformation }
Write-Host "Agent identities found: $($agents.Count)"
$inventory | Format-Table AgentName, Enabled, OwnerCount -AutoSize
