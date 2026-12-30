# Configure a dedicated local account and enable RDP.
# The password is supplied through the RDP_PASSWORD environment variable.
$ErrorActionPreference = "Stop"

$password = $env:RDP_PASSWORD
if ([string]::IsNullOrWhiteSpace($password) -or $password.Length -lt 16) {
    throw "RDP_PASSWORD must be set and contain at least 16 characters."
}

$username = "cloudrdp"
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force

$user = Get-LocalUser -Name $username -ErrorAction SilentlyContinue
if ($null -eq $user) {
    New-LocalUser -Name $username -Password $securePassword -FullName "Remote Desktop User" -Description "Temporary GitHub Actions RDP account" | Out-Null
} else {
    Set-LocalUser -Name $username -Password $securePassword
}

Add-LocalGroupMember -Group "Administrators" -Member $username -ErrorAction SilentlyContinue

Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server" -Name "fDenyTSConnections" -Value 0
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" -Name "UserAuthentication" -Value 1

Enable-NetFirewallRule -DisplayGroup "Remote Desktop"

Write-Host "RDP enabled with Network Level Authentication."
Write-Host "Dedicated account created/updated: $username"
