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

## PowerShell Automation

## Troubleshooting

## Validation and Results

## References
