# Ahmed Elsayed — July 2026 academic lab portfolio
# Newly assembled, read-only diagnostic reference. Not an original executed script.
# Requires appropriate local permissions and installed role-specific modules.
# No changes to roles, policies, services or storage are performed.
$checks = @(
    @{ Name = 'Network configuration'; Command = 'Get-NetIPConfiguration'; Args = @{} },
    @{ Name = 'Server roles'; Command = 'Get-WindowsFeature'; Args = @{} },
    @{ Name = 'Domain functional level'; Command = 'Get-ADDomain'; Args = @{} },
    @{ Name = 'Forest functional level'; Command = 'Get-ADForest'; Args = @{} },
    @{ Name = 'DHCP scopes'; Command = 'Get-DhcpServerv4Scope'; Args = @{} },
    @{ Name = 'DHCP failover'; Command = 'Get-DhcpServerv4Failover'; Args = @{} },
    @{ Name = 'DNS zones'; Command = 'Get-DnsServerZone'; Args = @{} },
    @{ Name = 'DNS scavenging'; Command = 'Get-DnsServerScavenging'; Args = @{} },
    @{ Name = 'WDS boot images'; Command = 'Get-WdsBootImage'; Args = @{} },
    @{ Name = 'WDS install images'; Command = 'Get-WdsInstallImage'; Args = @{} },
    @{ Name = 'Remote access'; Command = 'Get-RemoteAccess'; Args = @{} },
    @{ Name = 'iSCSI sessions'; Command = 'Get-IscsiSession'; Args = @{} },
    @{ Name = 'Volumes'; Command = 'Get-Volume'; Args = @{} },
    @{ Name = 'Deduplication'; Command = 'Get-DedupStatus'; Args = @{} }
)
foreach ($check in $checks) {
    Write-Host ("--- " + $check.Name + " ---")
    $command = $check.Command
    if (Get-Command $command -ErrorAction SilentlyContinue) {
        try { $parameters = $check.Args; & $command @parameters -ErrorAction Stop }
        catch { Write-Warning $_.Exception.Message }
    } else { Write-Warning 'Cmdlet unavailable on this host; check installed role/module.' }
}
# Review computer policy locally; output can contain sensitive identifiers.
gpresult /r /scope computer
# Never publish the raw output without review and redaction.
