#Requires -Modules ActiveDirectory

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Identity,

    [ValidateNotNullOrEmpty()]
    [string]$Server = 'DC01.lab.local'
)

$user = Get-ADUser -Identity $Identity -Server $Server -ErrorAction Stop
Get-ADPrincipalGroupMembership -Identity $user -Server $Server -ErrorAction Stop |
    Sort-Object -Property Name |
    Select-Object -Property Name, GroupCategory, GroupScope
