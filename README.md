# Active Directory Homelab – Windows Server 2022

Enterprise-style Active Directory homelab built to simulate a small business Windows domain environment.

This lab demonstrates hands-on configuration, administration, and troubleshooting of Active Directory Domain Services (AD DS), DNS, DHCP, Group Policy, and PowerShell automation.

**Kingsley Otoo · Zandvoort, Netherlands**

## Check one user's group membership

In the [Remote Desktop sign-in ticket](https://github.com/Tygun02/windows-it-support-lab/blob/main/docs/tickets/T002-RDP-Access-Denied-Group-Policy/README.md), I checked whether the test account belonged to the group named in the deny policy. [Get-LabUserGroup.ps1](scripts/Get-LabUserGroup.ps1) provides a read-only way to repeat the membership check.

From the repository root, run this on a Windows machine with the Active Directory PowerShell module installed, an account that can read the directory, and access to the lab domain controller and a global catalogue.

```powershell
.\scripts\Get-LabUserGroup.ps1 -Identity 'rdp.test' -Server 'DC01.lab.local'
```

The command lists group names, categories and scopes. Look for `RDP_Users`, which appears in the [original account membership screenshot](https://github.com/Tygun02/windows-it-support-lab/blob/main/docs/tickets/T002-RDP-Access-Denied-Group-Policy/2026-02-20-RDP-group-membership.png). To confirm that the policy change restored access, sign in to the workstation over Remote Desktop with the test account.

---

## What This Project Demonstrates

This project demonstrates my ability to build and manage a small enterprise-style Windows domain environment using Windows Server 2022 and Windows 11.

Key areas covered:

- Active Directory Domain Services (AD DS)
- DNS configuration and troubleshooting
- DHCP configuration and scope management
- Group Policy creation and testing
- Domain join and workstation administration
- PowerShell administration and automation

---

## Why This Matters for IT Support Roles

This lab reflects common real-world tasks performed by IT Support and Junior System Administrators, including:

- User account provisioning and management
- Group and permission administration
- Domain authentication troubleshooting
- DNS issue investigation
- Group Policy deployment and validation
- Remote access preparation and configuration
- Structured technical documentation

---

## Key Deliverables

- Fully configured Windows Server 2022 Domain Controller
- Windows 11 workstation successfully joined to the `LAB.local` domain
- DNS and DHCP services configured and validated
- Group Policy Objects created and tested
- Active Directory user and group administration
- PowerShell scripts used for administrative tasks
- Architecture diagram and supporting documentation

---

## Lab Environment

### Host Machine

- VMware Workstation
- Windows 11 Host

### Virtual Machines

- Windows Server 2022 (Domain Controller)
- Windows 11 Pro (Domain-Joined Client)

### Domain Name

- `LAB.local`

---

## Lab Architecture Diagram

![Lab Architecture](docs/images/Active-Directory-Homelab-Architecture.svg)

---

## Core Components Implemented

- Active Directory Domain Services (AD DS)
- DNS Server configuration
- DHCP configuration and scope management
- Organizational Unit (OU) design
- User and Group provisioning
- Group Policy Object (GPO) deployment
- Domain join configuration
- Remote Desktop configuration
- PowerShell-based administrative automation

---

## Skills Demonstrated

### Identity & Access Management

- User account creation and management
- Security group configuration
- OU structuring based on business model
- Delegation concepts

### Group Policy Management

- GPO creation and linking
- Local administrator policy control
- RDP restriction policy
- Policy validation using `gpresult`

### Networking Services

- DNS zone configuration
- Forwarders setup
- DHCP scope configuration
- IP lease management

### Troubleshooting

- Domain join failures
- GPO application issues
- DNS resolution errors
- User authentication problems
- RDP access control issues

---

## PowerShell Automation

- Bulk user creation scripts
- Administrative task scripting
- Robocopy-based backup scripting

---

## Validation & Testing

Each configuration was validated using:

- `gpresult /r`
- Event Viewer logs
- DNS resolution testing with `nslookup`
- RDP connection testing
- User login verification

Screenshots and evidence are stored within the repository.

---

## Purpose of This Lab

This homelab was built to simulate real-world Help Desk and Junior System Administrator scenarios, focusing on:

- Structured troubleshooting
- Documentation discipline
- Secure configuration practices
- Enterprise-style domain management

---

## Future Improvements

- Additional GPO security hardening
- Azure AD hybrid integration
- Backup and recovery scenario simulation
- Advanced PowerShell automation

---

**Role Target:** IT Support / Help Desk / Junior System Administrator
