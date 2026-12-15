---
title: Proposal of Project Nexus
author: Jonathan Villanueva
date: 12/14/2026
abstract: |
  As a part of Loyola's Cybersecurity program-- Project Nexus is
  designed to offer students a live environment in order to build
  both offensive and defensive capabilities in cybersecurity. It
  will introduce students to best practices in cybersecurity, and 
  will offer students valuable experience through hands-on interactive 
  work with realistic infrastructure. Its design and concept was brought 
  forth by undergraduates Jonathan "Finch" Villanueva, and Dalton Goodwin
  under the tutelage of Dr. Eric Chan-Tin.
---

# Introduction and Purpose
In December of 2026, the idea of **Project Nexus** was brought forth by Dr. Eric Chan-Tin
in order to enrich the learning experience of Loyola's Cybersecurity Program by using Virtual
Machines in order to simulate a realistic environment for students to practice cybersecurity skills 
within a realistic environment.

Expanding on this idea, I along with Dalton Goodwin (President of Loyola's Cybersecurity Competitions Group 7968) 
propose a **Live-Defense Model** in order to best prepare students for both Cybersecurity competitions, and professional
environments. The project, codenamed *The Nexus* will spearhead students into building real cybersecurity skills 
through hands-on experience and use real technologies and tactics used within the industry to best prepare students for their 
post-academic careers.

Seeing as this project is in its early stages; **we do expect** certain concepts in this document to change and 
adapt according to needs and constraints, which are not currently available at the time of writing.

\newpage
# Design
![Proposed Outline of Project Nexus](./images/Infrastructure.svg)

Above describes the high-level infrastructure design of Project Nexus. Students will be able
to interact with the infrastructure through a virtualized VPN server on Loyola's Network only accessible
within Loyola's network. This virtual server will be hosted through **OpenVPN**, and will serve as a layer
of protection from unauthorized connections to *The Nexus*, and as a way to isolate the scope of attacks to
specific IPs to not damage or impact other ITS services. 
\newpage
Conceptually, *The Nexus* should be comprised of **two** separate subnets hosting **three** servers each, 
simulating both a **Public** and **Private network** infrastructure as seen in real corporate environments.

At the beginning of each academic semester, these servers will be designed to be heavily insecure-- hosting
handwritten malicious software and exploits under the MITRE ATT&CK framework including (but not limited to):

- Reverse TCP shells and Established Persistence.\newline(MITRE ATT&CK T1219, T1543.002)
- Valid Accounts, Lateral Escalation via Vulnerable Accounts and Default Credentials. (MITRE ATT&CK T1078, T1021.004 T1078.003)
- (git server only) Supply Chain Compromise (T1195)

## Public Infrastructure
The public infrastructure will contain servers typically seen to have access to the public web-- including:

- A **HTTP Web Server** with a front-end system to interact with certain resources in the internal network; primarily with
the NOSQL authorization database, and a backend database containing sensitive data of user account details: including fake email addresses, 
fake credit card details, etc.
- A **NOSQL Database Server** containing authorization details for the web-server.
- A **Mail Server** designed to intake mail from the public using SMTP and IMAP.

## Private Infrastructure
The private infrastructure will contain servers typically hosted inside of the internal structure of
a company; including:

- A **File-sharing** server hosting SMB/samba that contains *sensitive company* documents; such as
forged financial statements, sensitive company data, and proprietary information.
- A **Git Server** hosting a handwritten RESTAPI to provide functionality for a database containing sensitive
information for the Web server.
- A **Windows Machine** designed to act as an *Employee Desktop* to best demonstrate how attacks targetting
non-technical employees can impact internal security.

## Scopes
Only machines inside of the QEMU/KVM environment are allowed to be targeted **with the exception**
of the Virtual VPN server.

\newpage

# Hardware Requirements
Ideally, we would like the base server to have **at least** 32GB of RAM, 24-cores available on the 
CPU capable of running at least 4.5GHz, and a total of 1TB of storage for storing disk images of each 
server.

This was calculated through the following estimations:

**Memory allocated for each machine:**

- 4 GB to account for OS overhead for the Primary Machine hosting the VMs. (4GB used total)
- 2 GB allocated for the virtualized VPN server. (6GB used total)
- 4 GB allocated for the 6 servers (32GB total)

**CPU cores allocated for each machine:**

- 4 cores available for the base OS to functionally operate.
- 2 cores assigned to the VPN (6 total)
- 3 cores for each of the 6 servers (3*6=18 cores; 24 total)

*The speed of the processor can be downscaled in accordance to costs; 4.5GHz was a general estimation.*

**Storage requirements for each server:**

- 20 GB for the Virtual VPN to be able to store logs (20GB total)
- 30 GB for each of the 6 servers (200GB total)
- The rest should be available for the base machine in order to store backups, QCOW2 images, and
Docker images/Nix configurations depending on which software solution we finalize on choosing.



# Management and Responsibilities
This section covers the responsibilities of students and student faculty to ensure that 
Project Nexus lasts long after the creators of leave Loyola to pursue their professional 
careers. 

In addition to this document, a public git repository will be available on the [7968 Organizational GitHub](https://github.com/7968luc)
containing all of the necessary information and documentation related to the maintenance, development, and history
of Project Nexus.

## Server Deployment and Maintenance
Deployment of the *Nexus* should be automated through shell scripts and QEMU/KVM software such as `virsh`.
In order to preserve working models, a proposed idea is to use **NixOS** or **Docker** over **Debian Linux** as the base operating system.
For the actual hardware/VM assigned for Nexus, and then store an **image of the deployed machine** or **nix configuration** externally to serve 
as a functional backup and baseline for future use.

Should the server rely on traditional hardware instead of a cloud-based server through another 
virtual machine, additional care and **routine maintenance of the server must occur every six months** through
system's diagnostic checks to ensure system reliability.

## Setup and Backups of the Virtual Machines
In addition to the baseline of the server, there should also be stored routine saving of each server's
`.qcow2` files. These backups should occur:

- Before the students compete in the live-defense portion.
- After the students compete in the live-defense portion.

This is to ensure that in **future events where Nexus** is used, students are able to study the methods used
during the event by previous students to build upon their methodology. This in conjunction with a **student-led
documentation process** will provide valuable insight for both participants and researchers into how specific
exploits worked and how they were discovered.

## Disk Cleanups
Depending on the storage usage of the base server and the virtualized VPN server, routine cleanups 
of the file systems must be made during the period of maintenance. 

During cleanups, logs can be deleted, whilst `.qcow2` **images MUST be compressed in the gzipped TAR** archive format (`.tar.gz`) and 
then uploaded to either a secondary storage solution or external git repository. Any and All Documentation must **MUST NOT BE DELETED**,
and must be saved onto an external device.


\newpage

# Live-Defense Model (LDM)
This section covers the **Live-Defense Model** (LDM) that Dalton Goodwin and I developed for this project. In this section,
we will cover the aspects that we believe will best prepare students for competitions such as the 
**Department of Energy's Cyberforce Competition** (excluding the Operational Technology portion with MODBUS and PLCs),
and the workplace-- highlighting skills required for both **Penetration Testers** and **SOC Analysts**. The LDM takes
heavy inspiration from the **United States' Department of Defense LVC (Live, Virtual, and Constructive) Modeling and Simulation**
used in the Military to best prepare soldiers for combat roles.

## Attack and Defense
In the Live-Defense Model, students are separated into two groups:

## Red Team: 
Responsible for writing and creating exploits prior to Blue Team response. It is suggested that
these students already have taken or enrolled in:

- **COMP264:** *Introduction to Computer Systems*
- **COMP271:** *Data Structures and Algorithms I*
- **COMP352/452:** *Computer Vulnerabilities*

However, we suggest that these roles also be available to talented students who demonstrate skills beyond course materials who
have not yet taken COMP352/452, or show genuine interest in learning these skills.

**The goal of the Red Team is to create methods of persistence and avoid detection by the Blue Team**.

## Blue Team: 
Responsible for finding exploits by the Red Team. Similar to the requirements for the Red Team, 
it is suggested that students taken or are enrolled in the following classes:

- **COMP347/447:** *Intrusion Detection*
- **COMP340/440:** *Computer Forensics*
- **COMP348/448:** *Network Security*

Once again, the roles for Blue Team are available for students who demonstrate skills beyond course materials
who have not taken these courses, or show genuine interest in learning these skills.

**The goal of the Blue Team is to detect intrusions and malware created by the Red Team, and prevent their access**.

\newpage
# Team Compositions:
Each team should comprise of six students, of which expertise or seniority will determine their position during
composition. Below is a list of each role and the preferred qualities for each role:

- **Team Captain**
- **'Scribe' or Documentation Writer**
- **2x Developers**
- **2x 'Fills'**
\newline 
*2x Analysts (Blue Team only) | 2x Testers (Red Team only)*


## Team Lead/Captain
Both teams will have a **Team Lead** that is responsible for organizing, orchestrating, and
developing protocols for both teams during setup, and live portions of the simulation. This role will be 
designated by the Director of Loyola's Cybersecurity program.

The Team Lead will be responsible for organizing their teams to best fit each person to an assigned role
best fit for each person's desire/expertise, and will delegate their tasks accordingly. Team Leads of both
the Red Team and Blue Team will be informed of the infrastructure that they are working with; and work closely
with all team members to best 

**It is expected of the Team Lead to demonstrate the following qualities:**

- **Be experienced with Cyber Competitions, or possess industry experience:** Competitions such as NCCDC, or Cyberforce are preferred;
Industry experience is completely optional-- but nonetheless will serve as greater insight for the rest of the team.
- **Capable of Adversarial Thinking:** Knowledgeable in the writing or understanding of exploits,
and be readily available to identify/create them.
- **Strong Understanding of Technologies/Protocols:** Including their use and application within environments.
- **Strong Principles in Cybersecurity:** Capable of implementing or attacking frameworks designed to maintain
system reliability, availability, and confidentiality.


**This role will functionally remain the same for both the Red Team and Blue Team.** Key difference lies in their team 
roles, and is deterministic on whether they are attacking or defending *Nexus* infrastructure.

## Scribe

The **Scribe** role is designated to be in charge of writing **all documentation of actions taken by their team,
in addition to preparing an analysis and summary for future students.** Ideally, they will also serve as the
communicative role between the Team Lead and other Team Members throughout the course of the simulation.

This role will be non-technical yet serve as a key role, as they will be documenting all actions by their team,
and then will **summarize the events that occurred during the simulation at the very end**.
*(Qualities continued on next page)*


**It is expected of Scribes to demonstrate the following qualities:**

- **Great Communication Skills:** Able to write documentation for technical and non-technical individuals to best
prepare for C-Suite documentation, and Developer documentation.
- **Technical Background:** Although the role itself is non-technical, we still do expect the scribe to have
a decent understanding of technologies in order to be able to talk about them in a meaningful manner. 
- **Ability to Effectively Synthesize Information**:



# Future-Proofing the Program
