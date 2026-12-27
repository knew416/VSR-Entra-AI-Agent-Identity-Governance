# Read-only: checks current status; does not enable or disable any identity.
[CmdletBinding()]
param([Parameter(Mandatory)][string]$AgentName)
$ErrorActionPreference = "Stop"
if (-not (Get-MgContext)) { throw "Connect to Microsoft Graph first." }
$uri = 'https://graph.microsoft.com/beta/servicePrincipals/microsoft.graph.agentIdentity?$select=id,displayName,accountEnabled'
$matches = @()
while ($uri) {
    $page = Invoke-MgGraphRequest -Method GET -Uri $uri
    $matches += @($page.value | Where-Object { $_.displayName -eq $AgentName })
    $uri = $page.'@odata.nextLink'
}
if ($matches.Count -ne 1) { throw "Expected exactly one matching agent, found $($matches.Count)." }
[PSCustomObject]@{
    AgentName = $matches[0].displayName
    Enabled = $matches[0].accountEnabled
    CheckedAtUTC = [DateTime]::UtcNow.ToString("o")
}
