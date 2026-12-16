# Active Directory Home Lab

## Overview

This project simulates a corporate Windows network environment using Active Directory and virtual machines in Oracle VirtualBox.

The lab focuses on domain administration, network services, user management, PowerShell automation, and network troubleshooting.

## Project Objectives

- Deploy and configure an Active Directory domain.
- Manage users, groups, and Organizational Units (OUs).
- Configure DHCP and DNS services.
- Implement NAT using Routing and Remote Access Services (RRAS).
- Automate bulk user creation with PowerShell.
- Join a Windows workstation to the domain.
- Identify and troubleshoot network connectivity and DNS issues.

## Technologies Used

- Oracle VirtualBox
- Microsoft Windows Server
- Microsoft Windows 10
- Active Directory Domain Services (AD DS)
- DNS
- DHCP
- RRAS / NAT
- PowerShell

## Network Topology

```mermaid
flowchart TD
    A([Internet]) --> B[VirtualBox NAT]
    B --> C[External NIC: 10.0.2.15]

    subgraph DC[Windows Server - Domain Controller]
        C --> D[mydomain.com]
        D --- E[AD DS / DNS / DHCP / RRAS-NAT]
        D --> F[Internal NIC: 172.16.0.1]
    end

    F --> G[Internal Network: 172.16.0.0/24]
    G --> H[Windows 10 - Domain Joined]
```

| Parameter | Configuration |
|---|---|
| Domain | mydomain.com |
| Internal Network | 172.16.0.0/24 |
| Server External IP | 10.0.2.15 |
| Server Internal IP | 172.16.0.1 |
| DHCP Range | 172.16.0.100 - 172.16.0.200 |
| Default Gateway | 172.16.0.1 |
| Internal DNS Server | 172.16.0.1 |
| DNS Forwarders | 8.8.8.8, 1.1.1.1 |

## Lab Environment

The lab consists of two virtual machines running on Oracle VirtualBox: a Windows Server acting as the Domain Controller and a Windows 10 workstation acting as the domain client.

### Virtual Machine Specifications

| Specification | Domain Controller | Workstation |
|---|---|---|
| Operating System | Windows Server 2019 | Windows 10 Pro |
| Hypervisor | Oracle VirtualBox | Oracle VirtualBox |
| Virtual CPUs | 2 vCPUs | 2 vCPUs |
| RAM | 3 GB | 2 GB |
| Virtual Disk Capacity | 20 GB | 20 GB |
| Network Adapter 1 | NAT | Internal Network |
| Network Adapter 2 | Internal Network | N/A |
| Internal IP Addressing | Static | DHCP |
| Role | Domain Controller | Domain Client |

## Implementation

### 1. Active Directory Domain Services (AD DS)

The Active Directory Domain Services role was installed on Windows Server 2019. The server was then promoted to a Domain Controller by creating a new forest with the root domain name `mydomain.com`.

This configuration enables centralized authentication and management of users, computers, and domain resources.

![Active Directory forest deployment](images/ad-domain-forest.png)

*Figure 1 — Creation of a new Active Directory forest.*

### 2. Organizational Units and Administrative Accounts

An Organizational Unit (OU) named `_ADMINS` was created to organize administrative accounts.

A dedicated administrative user was created and added to the Domain Admins group for domain management tasks within the lab.

![Administrative Organizational Unit](images/ad-organizational-unit.png)

*Figure 2 — Creation of the administrative Organizational Unit.*

### 3. Routing and Remote Access (RRAS)

Routing and Remote Access Services (RRAS) was configured to provide internet connectivity to the internal network through Network Address Translation (NAT).

The Domain Controller uses two network interfaces:

- External interface: connected to the internet through VirtualBox NAT.
- Internal interface: connected to the isolated lab network.

This configuration allows the Windows workstation to access external networks through the Windows Server.

![RRAS configuration](images/rras-configuration.png)

*Figure 3 — Routing and Remote Access configuration.*

### 4. DHCP Server Configuration

The DHCP Server role was installed and authorized in Active Directory to automatically distribute network configurations to client machines.

| Parameter | Configuration |
|---|---|
| Scope | 172.16.0.0/24 |
| Start IP | 172.16.0.100 |
| End IP | 172.16.0.200 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | 172.16.0.1 |
| DNS Server | 172.16.0.1 |
| DNS Domain | mydomain.com |

![DHCP scope configuration](images/dhcp-scope.png)

*Figure 4 — DHCP scope and IP address range configuration.*

### 5. DNS Server Configuration

The DNS service provides internal name resolution for the Active Directory domain and external name resolution through DNS forwarders.

The following DNS forwarders were configured:

- Google Public DNS: 8.8.8.8
- Cloudflare DNS: 1.1.1.1

The configuration was validated using the nslookup command from the client workstation.

## PowerShell Automation

A PowerShell script was developed and adapted from the original lab tutorial to automate bulk user provisioning in Active Directory.

The script reads a list of names from a text file, generates usernames, and creates standard domain accounts within the `_USERS` Organizational Unit.

### Script Features

- Automatic Organizational Unit verification and creation.
- Script-relative file paths using `$PSScriptRoot`.
- Automatic username generation.
- Secure password input without hardcoded credentials.
- Duplicate account detection.
- Mandatory password change at first logon.
- Exception handling and execution feedback.

### User Provisioning Workflow

1. Read names from the input file.
2. Verify the target Organizational Unit.
3. Check whether the user already exists.
4. Create the account in a disabled state.
5. Configure the temporary password.
6. Require a password change at first logon.
7. Enable the account.

### Script Files

- [create-users.ps1](scripts/create-users.ps1)
- [names.txt](scripts/names.txt)

### Execution

Run the following command from the scripts directory using an authorized Active Directory administrative account:

`.\create-users.ps1`

### Validation

The revised script successfully created and enabled a new domain account. A subsequent execution confirmed that existing accounts were skipped without duplication.

Existing accounts are intentionally not modified by the script, including disabled accounts.

![PowerShell automation validation](images/powershell-validation.png)

*Figure 5 — Successful user provisioning and duplicate account prevention.*

## Domain Join and Authentication

The Windows 10 Pro workstation was joined to the `mydomain.com` Active Directory domain.

The workstation was registered as `CLIENTE01` and became visible in the Computers container within Active Directory Users and Computers (ADUC).

![Domain-joined workstation](images/domain-computer.png)

*Figure 6 — CLIENTE01 registered in Active Directory.*

### Centralized User Management

The provisioned domain accounts are organized within the `_USERS` Organizational Unit.

This centralized structure allows administrators to manage user accounts and authentication through Active Directory.

![Active Directory users](images/ad-users.png)

*Figure 7 — User accounts provisioned during the initial lab implementation.*

### Authentication Validation

Domain membership and user authentication were verified through PowerShell using the `whoami` and `Get-CimInstance Win32_ComputerSystem` commands.

The results confirmed that the CLIENTE01 workstation belongs to the mydomain.com domain and that the user was authenticated using a domain account.

![Domain authentication validation](images/domain-validation.png)

*Figure 8 — Successful domain membership and user authentication validation.*

## Troubleshooting

Several technical issues were encountered during the implementation of the lab. Each issue provided an opportunity to practice troubleshooting and improve the environment.

| Issue | Diagnosis | Resolution |
|---|---|---|
| PowerShell could not locate names.txt | Incorrect relative file path | Implemented `$PSScriptRoot` |
| Duplicate Organizational Unit | The script attempted to create an existing OU | Added an OU existence check |
| Client unable to resolve DNS names | DHCP option 006 distributed an APIPA address as the DNS server | Configured the internal DNS server at 172.16.0.1 |
| External DNS resolution failure | Unresponsive IPv6 DNS forwarders | Configured working IPv4 DNS forwarders |
| Unable to join the domain | Windows 10 Home does not support Active Directory domain join | Replaced Windows 10 Home with Windows 10 Pro |
| PowerShell password configuration failure | User objects were created, but password configuration returned an access denied error | Separated account creation, password configuration and account activation |
| Duplicate user accounts on script re-execution | Existing accounts needed to be detected | Implemented a username existence check |

### Troubleshooting Tools

The following commands were used to diagnose and validate the environment:

- `ipconfig /all`
- `ipconfig /renew`
- `ipconfig /flushdns`
- `ping`
- `nslookup`
- `whoami`
- `whoami /groups`
- `Get-ADUser`
- `Get-ADOrganizationalUnit`
- `Get-CimInstance Win32_ComputerSystem`

### Key Troubleshooting Lessons

- Successful IP connectivity does not necessarily indicate successful DNS resolution.
- Domain clients must use a DNS server capable of resolving Active Directory records.
- Account creation and password configuration can fail independently.
- Proper error handling and validation improve the reliability of administrative automation.

## Validation and Results

The lab successfully demonstrated the integration of essential Windows infrastructure and identity management services.

| Validation Test | Result |
|---|---|
| Active Directory forest deployment | Passed |
| Organizational Unit creation | Passed |
| Administrative account configuration | Passed |
| DHCP address allocation | Passed |
| Internet connectivity through NAT | Passed |
| Internal DNS resolution | Passed |
| External DNS resolution | Passed |
| PowerShell user provisioning with the revised script | Passed |
| Duplicate account prevention | Passed |
| Windows workstation domain join | Passed |
| Domain user authentication | Passed |

### Limitations and Future Improvements

This environment was designed for educational purposes rather than production deployment.

Potential improvements include:

- Group Policy Objects (GPO) configuration.
- Security auditing and Windows Event Log analysis.
- Role-based access control and least privilege.
- Integration with a SIEM solution.
- Recovery of accounts left disabled after partial provisioning failures.
