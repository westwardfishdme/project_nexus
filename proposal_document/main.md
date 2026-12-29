---
title: Proposal of Project Nexus
author: Jonathan Villanueva and Dalton Goodwin
date: 12/14/2026
abstract: |
  As a part of Loyola's Cybersecurity program, Project Nexus is
  designed to offer students a live environment in order to build
  both offensive and defensive capabilities in cybersecurity. It
  will introduce students to best practices in cybersecurity, and 
  will offer students valuable experience through hands-on interactive 
  work with realistic networking infrastructure, high performance computing, 
  and access to cutting-edge AI research. Conceived by Dr. Eric Chan-Tin,
  and designed by undergraduates Jonathan "Finch" Villanueva, and Dalton Goodwin.
---

# Executive Summary
<!--
Draft by Dalton. Numbers to confirm before submitting:
- Cost: update if the hardware list changes (AM5 swap, GPU choices, second drive).
- Timeline: proposed dates, adjust to whatever Eric expects.
- "Phase 2" for the AI VM assumes we go with phasing.
-->

**Project Nexus** is a dedicated, on-premises server in the Doyle 312 lab that gives Loyola's cybersecurity
students a realistic, isolated environment to practice attacking and defending real systems. It was conceived
by Dr. Eric Chan-Tin and designed by undergraduates Jonathan "Finch" Villanueva and Dalton Goodwin, President
of Loyola's Cyber Competition Club (7968).

**The gap it fills.** Our courses teach offensive and defensive concepts, but none of them give students practice
defending a live network against an active adversary. That is the core skill tested in competitions such as the
Department of Energy's CyberForce Competition and NCCDC, and it is the day-to-day work of SOC analysts and
penetration testers. Nexus lets students build that experience before their first competition or their first job.

**What Nexus provides.**

- **The Gauntlet:** a simulated company network (web, mail, file sharing, Active Directory, Git, and database
servers) used for a semi-annual Red Team vs. Blue Team exercise. Red Team plants vulnerabilities and backdoors,
Blue Team finds and patches them, and the two teams meet in a scored, six-hour live event. Each cohort documents
its methods so the next one can build on them.
- **Virtual labs and compute:** on-demand virtual machines for coursework and projects, GPU-accelerated password
cracking, and a high-core-count CPU for compiling and testing software.
- **AI security research (Phase 2):** an isolated virtual machine for studying how open-weight AI models can be
misused in cyberattacks, with access limited to researchers approved by the department.

**Safety and oversight.** The Gauntlet runs on its own isolated network, reachable only from Loyola's network
through a VPN, with no traffic routed between it and the student lab machines. All participants follow written
rules of engagement. Designated student administrators maintain the server under faculty oversight, and any
security incident triggers immediate isolation from Loyola's network and a report to Loyola Information Technology Services (ITS) and the
program director.

**Cost.** A one-time hardware cost of approximately **$3,453**, itemized in [Hardware Requirements](#hardware-requirements).
The software stack is open source, and Windows systems can run on Microsoft's evaluation editions or Loyola's
academic licensing. The server is built to serve every cohort for years, not a single course.

**Proposed timeline.**

- **Spring 2027:** proposal review, approval, and hardware purchase
- **Summer 2027:** assembly, configuration, and testing
- **Fall 2027:** first Gauntlet run

**What we are asking for.** Approval and funding for the hardware, space and a network connection in Doyle 312,
coordination with ITS for VPN access, and a faculty sponsor to oversee the project.

\newpage

# Introduction and Purpose
In December of 2026, the idea of **Project Nexus** was brought forth by Dr. Eric Chan-Tin
in order to enrich the learning experience of Loyola's Cybersecurity Program by using Virtual
Machines in order to simulate a realistic environment for students to practice cybersecurity skills.

Expanding on this idea, I along with Dalton Goodwin, President of Loyola's Cyber Competitions Group (7968) 
propose both the creation of Project Nexus, and a local CTF using the **Live-Defense Model** which will use Project Nexus to 
better prepare students for both Cybersecurity competitions, and professional environments. The project will give students an opportunity to 
build real cybersecurity skills with hands-on experience, and use real technologies and tactics from within the industry to best prepare 
them for their post-academic careers.

Because this is a proposal, **we do expect** certain concepts in this document to change and 
adapt according to needs and constraints, which are not currently available at the time of writing.
\newpage

## What exactly is Project Nexus?

![Outline of Project Nexus](./images/infra2.svg)

**The Nexus** is a dedicated workstation designed to enhance the capabilities of students within the Cybersecurity
department using custom high-performance hardware to develop, research, and build offensive and defensive technologies 
within a safe and isolated environment. We expect it to be used privately for both graduate and undergraduate students within 
the Doyle 312 lab-- however, we are willing to set it up such that students who are participating in the NCL or other cyber competitions
may have temporary access to the server to make full use of the raw compute power.

The key difference between the current VM setup for the cybersecurity program is that **Project Nexus will forward
full use of a single powerful GPU** using OpenCL technologies to speed up the password-cracking process [@britten_fpga-accelerated_2023],
as well as provide a highly powerful CPU to compile, test, and deploy software models. 

In addition, a secondary GPU can be installed to **test and host a localized abliterated AI model** which may further advance researchers'
capabilities within the department. Access to this model is designated by the Director of Cybersecurity
program, and is further explained in a [later section.](#ai-security)


# Hardware Requirements
Ideally, we would like the base server to have **at least** 64GB of RAM, with 24-cores available on the 
CPU, and a total of 2TB of NVMe storage capable of storing disk images of each virtual machine, and other miscellaneous files.
These specs may adjust according to availability of resources and funding provided.

This was calculated through the following estimations:

### Memory allocated for each machine:

- 8 GB to account for OS overhead for the Primary Machine hosting the VMs. 
- 16 GB allocated for the VM hosting the AI model. (24GB used total)
- 2 GB allocated for each virtualized router. (32GB used total)
- 4 GB allocated for the 6 servers during the gauntlet (56GB total)

**(in the case where we have the workstations up instead of the Gauntlet infrastructure):**

- 8 GB for OS overhead on Primary Machine
- 16 GB allocated for the VM hosting the AI model. (24GB used total)
- 2 GB allocated for the virtualized router. (26GB used total)
- 4 GB allocated for each of the Linux VMs (34GB used total)
- 8 GB allocated for each of the Windows VMs (50GB used total)

If more memory is available: this memory should be automatically
allocated towards the primary machine, or towards other VMs inside of subnet 0.

### CPU core allocation estimations:

- 4 cores available for the base OS to functionally operate.
- 4 cores for the VM with the AI model (8 cores total)
- 1 core assigned to each virtualized router (12 cores total)
- 2 cores for each of the 6 servers (2*6=12 cores; 22 total)

**(in the case where we have the workstations up instead of the Gauntlet infrastructure):**

- 4 cores available for the base OS to functionally operate.
- 8 cores for the VM with the AI model (12 cores total)
- 1 core assigned to the virtualized router (13 cores total)
- 2 cores assigned to the 2 Linux VMs (17 cores total)
- 2 cores assigned to the 2 Windows VMs (21 cores total)

If more cores are available: these cores be automatically allocated towards the primary machine, 
or towards other VMs inside of subnet 0.

### Storage Estimations:

- 20 GB for each of the Virtual Routers  to be able to store logs (40GB total)
- 30 GB for each of the 6 servers (220GB total)
- 200 GB for the VM with local AI model (420GB total)
- 100 GB for the Windows Testing Virtual Machine (520GB total)
- 100 GB for the Linux Testing Virtual Machine (620GB total)

**The rest should be available for the base machine in order to store backups, QCOW2 images, and any other miscellaneous files from users.**

### GPU Estimations:
<!--passthrough will be annoying-->
- 1x 16GB card for local AI model (done through GPU passthrough)

<!--
This just needs to be a really shitty GPU; just for the base OS to have something 
to work with since passthrough disables the second GPU from being used.
-->

- 1x 8GB for base OS.

*Since passthrough disables the GPU to be used outside of the virtual container, a second less powerful GPU must be installed 
alongside for the base OS to be able to operate.* We will also use this second GPU to allow users to directly connect to the
server while the permitted users are using the AI model to allow for smooth operations for GPU-accelerated hashcracking.

# Recommended Hardware List and Costs
Below is a list of recommended hardware and their estimated costs (prices sourced through Newegg and Amazon)

<!--WOAH mama.-->

- **CPU:** AMD Ryzen 9950X 16 cores | 32-Thread ($500)

<!--
Only motherboard that I could find that was not terrible;
+ it has 2x NVME slots for further expansions;
+ 4x PCIe4x16 slots
This allows for further expansions
-->

- **Motherboard:** B850 Chipset motherboard (\$170 <= d <= $230)\newline
We may opt to choose from different sets of B850 motherboards to find a motherboard
that accomodates space and expansion slots for hardware, but a single one will be purchased.

<!--
Unless we want to turn the lab into a sauna, we should invest into liquid cooling.
Plus, threadrippers run HOT, so we prioritize this.
-->

- **CPU Cooling:** Noctua NH-D15 ($110)

<!--
It's not for gaming I promise.
This GPU was significantly cheaper than its workstation counterpart
the W7700 and was literally half the price. It's also supported by
Ollama which is what will be running on the AI vm.
-->

- **GPU 0:** GIGABYTE AORUS Radeon RX 6800 XT 16GB ($770)

- **GPU 1:** AMD Radeon Pro W5500 XT 8GB ($220)

- **Storage:** 2x Kingston NV3 1TB M.2 2280 NVMe PCIe 4.0 ($129*2)

<!--
Was debating on getting ECC RAM-- but literally there'd be
no fucking point for it and this is $200 cheaper.
-->

- **Memory:** A-Tech 64GB (4x16GB) DDR5 5200MHz DIMM PC5-41600 Non-ECC  ($1044)

<!--
Thing has 2x GPUs, a threadripper and a full ATX motherboard;
We're gonna need a lot of power to keep this thing functional.
-->

- **PSU:** CORSAIR RMx Series RM1000x ATX Power Supply ($210)

<!--
It's large enough to fit everything I hope...
-->

- **Case:** Corsair FRAME 4000D RS Black Steel ($111)

<!--
I knocked this cost down all the way from $4.7k btw.
I had to figure out which parts would be more cost-efficient
to be able to replace.
-->
**Total Estimated Cost:** $3,453

As an argument for the heavy-upfront cost: 
We expect this server to be in use for the foreseeable future. 
It was designed to be able to handle the intense and heavy workloads that is
required by both researchers and students within the cybersecurity program.

These tasks include:

- Software compilation
- Intense Student Use of provided systems
- Intense VM workloads
- Intense AI workloads

All of which are computationally expensive enough to justify the hardware cost requested 
from the Loyola Computer Science Department. Assembly of the server will be done
by Jonathan V. and Dalton G.

# Software
The base machine for Project Nexus will be running **Debian Linux** set up with **SELinux** to ensure that
the KVM based machines have an additional layer of security implemented on top of them to further
isolate and protect essential system files.

## Virtualization
For emulating the servers, we suggest QEMU/KVM over **Proxmox** or **libvirt**. We may choose
to have both installed just to see which KVM front-end we prefer and then based on the pro's and
con's of each choose to keep one and uninstall the other. This will be done and tested individually
before any hardware is assembled.

**For the actual Virtual machines themselves, we will use the latest versions of:**

### OS for the Base VMs:

- OpenBSD (Routers)
- Kali Linux (Local AI VM)
- Ubuntu Linux (Linux test environment VM 1)
- Debian Linux (Linux test environment VM 2)
- Windows 10 Home (Windows test environment VM1)
- Windows 11 Enterprise (Windows test environment VM2)

### OS for Gauntlet VMs:

- OpenBSD (Routers)
- Debian Linux (Web server, Mail server)
- Ubuntu Linux (NOSQL database server)
- Fedora Linux (Git server)
- Windows Server 2022 (SAMBA and AD server)
- Windows 11 Enterprise (Windows Desktop)

(See Appendix Entry A)

## Why Kali 
We would like to use Kali Linux for the base VM for the AI model to provide the localized agent 
access to the same toolkit current threat actors are utilizing to be able to study how exactly agentic
attacks are affecting the overall industry. We will allow students to task the agent with attacking Windows machines,
Linux environments, and other machines within the virtualized environment.

(See Appendix Entry C)

## VM Software and Technologies
In addition to hardening essential system services to implement Secure-By-Design principles, we will also install and use:

- **Firewall:** `ufw` and `iptables`.
- **IDS:** `snort` and `dumpcap` from the wireshark-cli utilities will be used to regularly monitor traffic on the machine.
- **Remote Shells:** OpenSSH with public key authentication only; Passwords disallowed.

We also require `git` and several packages for programming languages to be allowed and accepted. 

Below is a supplementary list of utilities that will also be installed on Base VMs:

### All servers:

- `ufw` (Linux only)
- OpenSSH (Hardened)
- FreeRDP (Windows clients)

## Gauntlet Software
The Gauntlet will contain an admixture of custom written software written by Finch, 
and will use the following software included with the base .qcow2 image:

### All servers:

- `ufw` (Linux only)
- OpenSSH (Improperly configured)
- FreeRDP (All Windows machines)


### Web Server:

- Apache
- git

### Mail Server:

- postfix
- dovecot
- telnet

### Internal git server
- git
- Custom RESTAPI (written by Jonathan V.)

### NoSQL server
- Custom Database system to interact with the **web server**. (written by Jonathan V.)


# Management and Responsibilities
This section covers the responsibilities of students and faculty to ensure that 
Project Nexus lasts long after the creators leave Loyola to pursue their professional 
careers. 

In addition to this document, a public git repository will be available on the [7968 Organizational GitHub](https://github.com/7968luc)
containing all of the necessary information and documentation related to the maintenance, development, and history
of Project Nexus. The Gauntlet ([see here](#the-gauntlet)) will have its own repository detailing tactics and documentation for use within
the broader Loyola Cybersecurity Department and student body.

## Server Deployment and Maintenance
Deployment of virtual machines on the Nexus and Gauntlet should be automated through shell scripts and QEMU/KVM software such as `virsh` on authorized 
user accounts. In order to preserve working models, a proposed idea is to use **NixOS** or **Proxmox** over **Debian Linux** as the base operating system.

**Routine maintenance of the Nexus server must occur every six months** through system's diagnostic checks to 
ensure system reliability. Any hardware expansions or replacements to the Nexus must go through the Director of the 
Cybersecurity program at Loyola University before any changes are to be made. This is for both financial and security
purposes.

## Documentation and Source Code
Administrative users and general users should regularly document methodology, process and techniques for their
work inside of the Nexus. Additionally, any source-code for projects should and will be readily available for users to access on the 
primary OS and preferably use git for version control. All work conducted inside of the Nexus is suggested to be licensed under the GPL-3.0 
in order to preserve integrity of research, and allow for other users to freely browse and modify the source code of developed projects.
For certain projects, we may choose to opt for a private source-available model in the interest of public safety or intellectual properties.

## Security
User permissions are limited to the scope of use and administrative capabilities of specific students who are designated by the
Director of Cybersecurity. This group will:

- Be able to start and stop the Gauntlet at will.
- Be responsible for server maintenance and backups. 
- Manage firewall rules, server software, and general server security.
- Manage, add, and remove users at the discretion of the Department.
- Manage user groups.
- Manage, add, and remove virtual machines on the Nexus.
- Perform regular security audits on the Nexus.

**In the case of a cybersecurity incident**, the server must be disconnected and completely isolated from the ITS and general Loyola network.
In addition, a fully detailed report of the incident must be forwarded to both the Director of Cybersecurity, and Loyola ITS department.

Incidents may include, but are not limited to:

- Unauthorized connections made to the Nexus.
- Unauthorized administrative logins.
- Breach of containment of Gauntlet/VM based malware.
- Breach of containment regarding the abliterated AI agent.
- Any and all breaches of trust by any of the student-led administrators.

Users of the server under **no circumstance should receive root permissions on the base OS**.
However they may receive root capabilities on the virtual machines in order to begin practicing and setting
up system services. Depending on the user request, they may get a login shell on the base machine with minimal
permissions. Users may request access to the primary machine in cases where:

- They require raw computation power for software compilation to x86-64 binaries: 

(Availability dependent; no more than 40% utility and code must be audited beforehand)

- They require raw computation power for hashcracking passwords. (Max 4 sessions)

### Custom Software
Systems administrators may also choose to write their own utilities and services, however should a administrator wish
to write a system service for Nexus, it must be audited by at least ONE of the other administrators before being enabled
as a system service. This is to ensure that the quality of the service undergoes a form of code review and audits before
officially becoming an official service of the server. Should there be no administration team and a single admin runs the
server: the code may be forwarded to a volunteer in the Computer Science Department in the form of a public git repository.

All software projects for the server may be hosted on a folder accessible by the administration team.

### AI Security
**Use of the abliterated AI model is strictly reserved for students appointed by the Director of Cybersecurity**.
This is due to several ethical concerns and risks surrounding the use of the abliterated models in the development of
potential malware and the dangers of unrestricted agentic AIs.

In order to address this properly, we suggest that an isolated virtual machine is run on the server 
with GPU passthrough to provide the AI model the necessary VRAM to run. (See Figure 1 for more details.)

### Virtual Routers
The virtual routers will be administrated directly to prevent leaks onto the wide-area network.
These routers will run OpenVPN to allow clients to connect to servers and services within the
internal network. Further testing will need to be conducted to check if this implementation works
before setting up the other VMs.

## Backups
In addition to backing up the actual server itself, there should also be stored routine saving of certain VM's 
`.qcow2` files. Backups should occur:

### General 

- For the base machine: **every 2 weeks** with rollbacks readily available for the last month.
- For the AI Virtual Machine: **every 2 weeks**
- For the Routers: **every 4 weeks**
- No backups for any of the other General Purpose VMs; **a fresh install should occur at the end of the academic year**.

Backups for the base machine should be stored externally.

## Disk Cleanups
Depending on the storage usage of the base server and the virtualized VPN server, routine cleanups of the file systems must be made during the period of maintenance. 

During cleanups, logs and non-essential files can be safely deleted, whilst `.qcow2` **images for the Gauntlet MUST be compressed into a single archive as a gzipped TAR file**  (`.tar.gz`). 
These will be stored directly on disk or externally, and **never deleted.**

In the case of documentation, any and all documentation **MUST NOT BE DELETED**, and must be saved 
onto the public git repository for all students to be able to access.
This is to ensure that in **future events where Nexus** is used, students are able to study the methods used
by previous students to build upon their methodology. This in conjunction with a **student-led documentation process** 
will provide valuable insight for both students and researchers into how specific exploits worked, the approach towards certain technologies, etc.

# General Use
This section covers the outlined General use of the Nexus server, as well as provide further details of aforementioned use cases. We will also
discuss and outlined use policies, and VM access and creation policies here.

## AI VM
As mentioned earlier, an abliterated model is to be installed in a contained VM to be able to conduct 
research on AI capabilities in cybersecurity. This VM will be restricted under the general VMs and receive
strict rules regarding outbound access to the general WAN. The only available ports for this VM should be:

- inbound and outbound port 22; for OpenSSH.

All other ports will be blocked by the router to this machine in specific to minimize scope of capabilities with the exception
of targeting other servers being hosted on the local area networks.

Since there are some external connections, only trusted users are allowed to connect to this VM. 
This VM will also be monitored very closely by server administrators to ensure that use of the 
abliterated AI is not being used in an unethical manner to facilitate attacks outside of 
the bounds of the localized Virtual Machines.

## Virtual Labbing
The high core count and massive amounts of memory allows the Nexus to be able to host numerous virtual machines
within the server to be able to openly work with several Operating Systems without much worry of potential costs
to overall system performance. We expect these Virtual Machines to be used by all students to be able to test and
deploy custom malicious software throughout the semester in a safe and contained environment. Because these servers
are expected to be tested on with exploits, we are limiting the ports to only allow SSH connections in over port 22.

Certain VMs will also be allowed to have some more privileges in regards to port availability. This will need to be
discussed with server administrators in order to determine what ports need to be available depending on the project
proposed by the student.

Certain VMs may be constructed to be used in purely offline environments for interacting with any external malware; 
Testing for these are to be done in-person and requested to be operated with oversight by server administrators. 

## High Performance Computing
Nexus will also provide its users with a high-performance computing environment. We expect users to use the server
for any general purpose computing needs, including:

- Software and Exploit Development.
- Password Cracking enhanced with GPU acceleration using OpenCL.



# Live-Defense Model (LDM)
This section covers the **Live-Defense Model** (LDM) that we developed for this project. In this section,
we will cover the aspects that we believe will best prepare students for competitions such as the 
**Department of Energy's Cyberforce Competition** (excluding the Operational Technology portion with MODBUS and PLCs),
and the workplace-- highlighting skills required for both **Penetration Testers** and **SOC Analysts**. The LDM takes
heavy inspiration from the **United States' Department of Defense LVC (Live, Virtual, and Constructive) Modeling and Simulation**
used in the Military to best prepare soldiers for combat roles [@sticha_individual_2002].


## The Gauntlet
The Gauntlet is a semi-annual challenge where students will compete against each other in a King-of-the-Hill style CTF.
The Gauntlet is to be conducted in 3 stages:

1. Exploitation Stage (3-4 weeks; Beginning of the Semester and prior)
2. Patching Stage (2 weeks; Middle of the semester)
3. Live exploitation stage (1 day; weekend after Patching Stage)

The **Gauntlet** is a challenge designed under the LDM that will occur during the final half of the semester,
where students are to be split into two teams: the first team is exploiting the internal infrastructure
prior to its secure state for about 4 weeks, and the second team is to discover these exploits within a 2 week period
after the initial 4 week period to be able to prevent the first team's access to the internal infrastructure. Every year,
the infrastructure should remain the same; whilst the methods of exploitation should change. At the end of the gauntlet,
students are to collaborate on their methods of discovery and exploitation to better innovate their forms of attack and
defense for the next year/semester. We do expect students to participate again in following Gauntlet runs, however to 
allow other students to participate, we will expand team sizes.

In the Gauntlet, students are separated into the following two groups:

## Red Team: 
Responsible for writing and creating exploits prior to Blue Team response. It is suggested that
these students have taken or are enrolled in:

- **COMP264:** *Introduction to Computer Systems*
- **COMP271:** *Data Structures and Algorithms I*
- **COMP352/452:** *Computer Vulnerabilities*

However, we suggest that these roles also be available to talented students who demonstrate skills beyond course materials who
have not yet taken COMP352/452, or show genuine interest in learning these skills.

**The goal of the Red Team is to create methods of persistence and avoid detection by the Blue Team**.

## Blue Team: 
Responsible for finding exploits planted by the Red Team. Similar to the requirements for the Red Team, 
it is suggested that students taken or are enrolled in the following classes:

- **COMP347/447:** *Intrusion Detection*
- **COMP340/440:** *Computer Forensics*
- **COMP348/448:** *Network Security*

Once again, the roles for Blue Team are available for students who demonstrate skills beyond course materials
who have not taken these courses, or show genuine interest in learning these skills.

**The goal of the Blue Team is to detect intrusions and malware created by the Red Team, and prevent their access**.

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
designated by election of the team majority.

The Team Lead will be responsible for organizing their teams to best fit each person to an assigned role
best fit for each person's desire/expertise, and will delegate their tasks accordingly. Team Leads of both
the Red Team and Blue Team will be informed of the infrastructure that they are working with; and work closely
with all team members to best coordinate each person's roles and jobs.

**It is expected of the Team Lead to demonstrate the following qualities:**

- **Be experienced with Cyber Competitions, or possess industry experience:** Competitions such as NCCDC, or Cyberforce are preferred;
Industry experience is completely optional-- but nonetheless will serve as greater insight for the rest of the team.
- **Capable of Adversarial Thinking:** Knowledgeable in the writing or understanding of exploits,
and be readily available to identify/create them.
- **Strong Understanding of Technologies/Protocols:** Including their use and application within environments.
- **Strong Principles in Cybersecurity:** Capable of implementing or attacking frameworks designed to maintain
system reliability, availability, and confidentiality.


**This role will functionally remain the same for both the Red Team and Blue Team.** Key difference lies in their team 
roles, and depends on whether they are attacking or defending *Gauntlet* infrastructure.

## Scribe

The **Scribe** role is designated to be in charge of writing **all documentation of actions taken by their team,
in addition to preparing an analysis and summary for future students.** Ideally, they will also serve as the
communicative role between the Team Lead and other Team Members throughout the course of the simulation.

This role will be non-technical yet serve as a key role, as they will be documenting all actions by their team,
and then will **summarize the events that occurred during the simulation at the very end**.

At the end of the event, both scribes will collaborate on producing a final markdown document 
containing a single detailed technical summary to be used in further research.

**It is expected of Scribes to demonstrate the following qualities:**

- **Great Communication Skills:** Able to write documentation for technical and non-technical individuals to best
prepare for C-Suite documentation (Blue Team only), and Developer documentation.
- **Technical Background:** Although the role itself is non-technical, we still do expect the scribe to have
a decent understanding of technologies in order to be able to talk about them in a meaningful manner. 
- **Great Story-telling abilities:** Required to be able to summarize in detail what occurred during the event; 
what went well and what went wrong.


## Developers

The role of the **Developer** will differ between the Red and Blue Teams.
In the case of the Red Team, the developers will handle exploit design,
detection evasion, and develop methods of persistence on the machines.
During the live portion, the developers alongside the testers will exploit
the machines and cause as much damage to the systems as possible.

Meanwhile, Blue Team developers will develop scripts to automate procedures,
fix any software vulnerabilities present on the system, and add/develop software-based 
solutions for the servers.

**It is expected of Developers to demonstrate the following qualities:**

- **Strong Technical Background:** Required to understand what software should be used to secure devices.
- **Software Development:** Required for developing automated solutions.


## Fill Roles (Testers/Analysts)

**Fill roles** are roles within both teams that work out the designed strategies by the
Team Lead, and work closely with the scribe and developers. Participants assigned to this
role are expected to be well-rounded individuals who are not particularly experts in any
subject, but have the capabilities to contribute to the overall goals of either side.

**Analysts** are the Blue Team version of the **fill role**. They are expected to:
- Assist in administration of the servers.
- Administrate and secure the servers with tooling either 
written by the **Developers** or suggested by the **Team Lead**.

**Testers** are the Red Team version of the **fill role**. They are expected to:
- Facilitate the exploitation of the servers during the 
live portion alongside the **developers**.
- Perform active reconaissance during the live portion.
- Look for potential vulnerabilities alongside the **Developers** and **Team Lead**.

Both roles will also regularly communicate with the **Scribe** to point out any anomalies
they have found during the exploitation and patching stages.

# Rules 
The following rules are hard rules to facilitate a safe and secure environment that is not destructive to ITS infrastructure or
Gauntlet infrastructure.

- All attacks must be isolated to the Gauntlet servers.
- Red Team may not perform a DDoS, SYN flooding, or ping floods. Application-layer DOS is permitted.
- No targeting of the Routers are allowed.
- Red Team may not interact with the scoring accounts directly; No password changes etc.
- Red Team may only destroy **3 of the 6 Gauntlet servers**; Routers not included.
- Red Team Destruction of any server may only occur a half-hour before the end of the Gauntlet.

## Exploitation Stage
During the **exploitation stage**, Red Teamers are allowed access to the Gauntlet infrastructure.
From here-- they will find, design, deploy and test exploits on the servers. Red Team is encouraged
to implement detection evasion systems within their exploits to facilitate a truly realistic simulation.

Details on their exploits will also be documented by their team **scribe** to be able to document what methodology
they used to be able to exfiltrate data, tamper with system security, and provide them access to the servers.

Red Team will be given 3-4 weeks in advance to work on their exploits; But may opt to develop exploits prior
to this stage to be able to use on the server. Due to the time advantage, Red Team is **limited to 5 exploits and 4 backdoors** 
per server (30 exploits total; 24 backdoors total)

## Patching Stage
During the **patching stage**, Red Team access will be **revoked** and Blue Team will then have access to the servers.
During this stage, Blue Team is expected to install and configure software to secure the servers, build and modify automated scripts
to enhance system security and improve system reliability, and discover and remove any exploits created by the Red Team.

## Live Event
During the **live event**, both Red and Blue Team gain access to the servers to be able to compete one-on-one with each other.
The live event is expected to land on a weekend to ensure availability for all participants, and can be conducted online.
The live event is scheduled to run for a total of 6 hours (8 a.m. CDT -> 2 p.m. CDT).

# Scoring
In order to better measure the performance of each team there is a scoring chart based on the following
conditions; All scores will be calculated through automated scripts that check for service outages and
implementations.

### Red Team
Scoring will be based on the following:

- For every custom exploit written: **add 150 points** (max 4500pts)
- For every backdoor implemented: **add 125 points** (max 3000pts)
- For every hour during the live event where an exploit remained unpatched: **add 20 points** (max 120pts)
- For every server that retained access: **add 100 points** (max 600pts)
- For every server that gets wiped: **add 200 points** (max 1200pts)

**Total Possible Points: 8670pts**

### Blue Team
Scoring will be based on the uptime and reliability of the servers:

- For every exploit discovered: **add 150 points.** 
\newline(max 3750pts; scaled to total exploits written)
- For every backdoor discovered: **add 125 points.** (max 3000pts)
- For every hour during the live event services remained up: **add 100 points.** (max 600pts)
- **For each server that Red Team is able to access by the end of the Gauntlet, subtract 100 points.** (max loss: -600pts)
- **For each server that Red Team wipes: subtract 200 points.** \newline(max loss: -800pts)

*(Shutting down machines not allowed)*

**Total Possible Points: 7350pts** \newline
**Max Loss: -1200pts**

Note: scoring will take place during and after the event. All points will be tallied by a third party administrator.

## Automated Scoring System
An automated scoring system will be implemented for each service on a case by case basis. 
Details of the scoring system will be designed and outlined at a later date.

## Inherent Blue Team Disadvantage
Because the Blue Team is at an inherent disadvantage due to the lack of time-- scoring will be adjusted
on a case-by-case basis to better balance the outcome of the simulation. However, to better incentivize
the real-world consequences of attackers retaining access to systems, we want to demonstrate this through
a unbalanced zero-sum game.

# Gauntlet Design

![Proposed Outline of Gauntlet Infrastructure](./images/Infrastructure.svg)
Above describes the high-level infrastructure design of the '**Gauntlet**', an internal network of virtual machines hosted 
within Project Nexus. During the 'Gauntlet', Students will be able to interact with the Gauntlet infrastructure through a separate 
virtualized VPN server hosted on the Nexus only accessible within Loyola's network. This virtual server will be hosted through **OpenVPN**
on subnet 1 and will serve as a layer of protection from unauthorized connections to the Gauntlet, and as a way to isolate the 
scope of attacks to specific IPs to not damage or impact other ITS services.

Conceptually, the Gauntlet should be comprised of **two** separate subnets hosting multiple servers, 
simulating both a **Public** and **Private network** infrastructure as seen in real corporate environments.

At the beginning of each academic semester, these servers will be designed to be heavily insecure-- hosting
handwritten malicious software and exploits under the MITRE ATT&CK framework including (but not limited to):

- Reverse TCP shells and Established Persistence.\newline(MITRE ATT&CK T1059 + T1071, T1543.002)
- Valid Accounts, using Lateral Escalation via Vulnerable Accounts and Default Credentials. (MITRE ATT&CK T1078, T1021.004, T1078.001+T1078.003)
- (git server only) Supply Chain Compromise (T1195)

## Public Infrastructure
The public infrastructure will contain servers typically seen to have access to the public web-- including:

- A **HTTP Web Server** with a front-end system to interact with certain resources in the internal network, primarily with
the NoSQL authorization database, and a backend database containing sensitive data of user account details: including fake email addresses, 
fake credit card details, etc.
- A **NoSQL Database Server** containing authorization details for the web-server.
- A **Mail Server** designed to intake mail from the public using SMTP and IMAP.

## Private Infrastructure
The private infrastructure will contain servers typically hosted inside of the internal structure of
a company, including:

- A **File-sharing** server hosting SMB shares that contains *sensitive company* documents: such as
forged financial statements, sensitive company data, and imaginary proprietary information.
- A **Git Server** hosting a handwritten RESTAPI to provide functionality for a accessing a database 
containing sensitive information for the Web server. This server provides live updates to the primary web
server acting as a 'production' machine.
- A **Windows Machine** designed to act as an *Employee Desktop* to best demonstrate how attacks targeting
non-technical employees can impact internal security.

## Scopes
All machines inside of the Gauntlet subnet environment are allowed to be targeted **with the exception**
of the Virtual Routers. 

# Project Outline
This section outlines the expected timeline of the following events 
that will occur should we receive funding for this project-- 
in addition to delegating the tasks for setup and initial management 
of systems.

- Server Assembly: Dalton and Finch
- Server OS initial installation and setup: Finch
- Server security: Finch
- Creation and setup of Virtual Routers: Finch
- Testing of Virtual Routers: Dalton and Finch
- Setup of VMs: Dalton and Finch
- Server Maintenance: Dalton and Finch

Server should take about 2 weeks to assemble and get setup
Once assembled, Finch will begin writing scripts to automatically
setup and teardown virtual machines, and begin setting up and testing the
virtual routing technology with OpenBSD. 

During this period, we will also need to contact ITS to know which IP address blocks are available.
Preferably, we would prefer the address space to be within the 10.0.0.0/8 range, 
however this may change based on availability of IP blocks within the ITS range.

Once fully setup, we will want to notify students in the Cybersecurity program that the service to work 
and tinker with Nexus is readily available should they want to practice Live Linux Administration.

## Initial Administration Team:
The initial administration team should be delegated by a request to join.
We wish to have at minimum 3 voluntary administrators at all times in order
to maintain a close eye on system activity, logins, and server use.

The following list is a suggestion of linux administrators that we
forsee joining the administration team at the start:

- Dalton Goodwin
- Jonathan "Finch" Villanueva

We will still need one to two more voluntary administrators. Of which we may 
select to offer positions of server administration to one of the following
students:

- Daniel Gaevskiy
- Lynette Lim
- Joe Montroy
- Emil Shahbazov

Should they accept the position, Finch will brief them and train them in administering user accounts, setting up roles
and be provided with a document on how to use and monitor system utilities and resources using the tools on the system.

(See Appendix entry B)

## How access should be given
All students requesting access to the server must send generated public SSH keys 
to Finch or Dalton over Microsoft Teams, or through email. Once their key is received, we will create users
on the machine with their LUC username and with limited permissions. Their permissions will include:

- Connection to specified VMs 
\newline(with a max of 4 vms open per user-session; see Figure 1.)
- Use of server utilities

In order to reserve system utilities, the administration team may choose to limit specific users 
access on the server depending on their tasks, needs, and requests. Should a user not have an idea
of what they want to do, an open-source CLI utility titled `ideatool` written by Finch will 
provide them with a list of ideas of what they can do with the virtual machines. Such options include:

- Setting up a local DNS service.
- Setting up a web server.
- Monitoring Remote Traffic using wireshark-cli utilities.
- Basic reverse TCP shell creation and detection (in different languages).
- Checking and parsing SSH logs.
- Linux System Administration techniques.
- Setting up and effectively using auditd to monitor `execve` calls.

They will have the opportunity to work within dedicated Linux environments. Should they
damage or impair their virtual server to any capacity, an administrator will handle the reinstallation 
of their given VM.

### Abliterated AI
Users must request permission from the Director of Cybersecurity to request access
to use the abliterated AI model. Once granted, a message should be sent to the administration team
via email with the following information:

- Student's name
- Reason for request
- Student's acceptance to the team's written terms and conditions of use.

Of which their use of the AI will be closely monitored by the administration team, regularly logging
the user's login times, prompts, etc. They may choose to use the AI agent to attack other servers inside
of the local virtual network (either designated window's machine).

## Use of the Base VM's

The following servers are reserved purely for testing Offensive measures:

- Ubuntu Linux
- Windows test environment 1
- Windows test environment 2

Of which Finch will setup insecure configurations on the Ubuntu machine,
and disable security protections on the Windows machines. This is to allow
users to practice penetration testing and allow users to build their own exploits
on the server.

# Conclusion
# Appendix

## Entry A: Choice in VM Software

Whilst in the design process, we wanted to use Operating Systems that students 
had some familiarity with, and Operating Systems most commonly found in industry
systems. As for choosing the versions of each, it is likely that we will just
select vulnerable versions and keep them at those versions.

## Entry B: Choice in Student Recommendations

These students were the first choice of selected volunteers based on their activity in the
Loyola Cybersecurity Club Community and/or experience with homelabbing.
This list was handselected based on conversations they have had with the authors of this document.

We may reach out to all of these students individually to offer them the position of admin.

## Entry C: Abliterated AI Model
The abliterated AI model will likely be Qwen 25B hosted over ollama installed on the Kali machine.
Kali is a Debian based Operating System that allows us to use a rolling release distribution to
best simulate an attacker VM. It is also likely that we will have other Kali VMs spawn for other
users to use on request.

# Glossary


# Bibliography
