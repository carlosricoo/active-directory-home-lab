
# Active Directory Bulk User Creation
# Revised for the Active Directory Home Lab

Import-Module ActiveDirectory

$domain = Get-ADDomain
$ouName = "_USERS"
$ouPath = "OU=$ouName,$($domain.DistinguishedName)"

$names = Get-Content "$PSScriptRoot\names.txt" -ErrorAction Stop
$password = Read-Host "Enter a temporary lab password" -AsSecureString

# Create the Organizational Unit if it does not exist
if (-not (Get-ADOrganizationalUnit -Identity $ouPath -ErrorAction SilentlyContinue)) {
    New-ADOrganizationalUnit -Name $ouName `
        -Path $domain.DistinguishedName `
        -ProtectedFromAccidentalDeletion $true
}

foreach ($name in $names) {

    $parts = $name.Trim() -split '\s+'

    if ($parts.Count -lt 2) {
        continue
    }

    $first = $parts[0]
    $last = $parts[-1]

    $username = ($first.Substring(0,1) + $last).ToLower()
    $username = $username -replace '[^a-z0-9]', ''

    if ($username.Length -gt 20) {
        $username = $username.Substring(0,20)
    }

    # Skip existing users
    if (Get-ADUser -Filter {SamAccountName -eq $username}) {
        Write-Warning "User $username already exists. Skipping."
        continue
    }

    try {
    New-ADUser `
        -Name $username `
        -GivenName $first `
        -Surname $last `
        -DisplayName "$first $last" `
        -SamAccountName $username `
        -UserPrincipalName "$username@$($domain.DNSRoot)" `
        -Path $ouPath `
        -Enabled $false `
        -ErrorAction Stop

    Set-ADAccountPassword `
        -Identity $username `
        -Reset `
        -NewPassword $password `
        -ErrorAction Stop

    Set-ADUser `
        -Identity $username `
        -ChangePasswordAtLogon $true `
        -ErrorAction Stop

    Enable-ADAccount `
        -Identity $username `
        -ErrorAction Stop

    Write-Host "Created user: $username" -ForegroundColor Green
    }
    catch {
        Write-Warning "Failed to create ${username}: $_"
    }
}
