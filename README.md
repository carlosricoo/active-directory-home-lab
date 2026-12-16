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

## Lab Environment

## Implementation

## PowerShell Automation

## Troubleshooting

## Validation and Results

## References
