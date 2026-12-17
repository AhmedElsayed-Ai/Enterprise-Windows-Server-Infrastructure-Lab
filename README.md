# Enterprise Windows Server Infrastructure | Active Directory & IT Operations

**Ahmed Elsayed · triOS College · Academic infrastructure lab · July 2026**

[Ahmed Elsayed — Personal Website & Technical Portfolio](https://ahmedelsayed-ai.github.io/AhmedElsayed-Ai/)

An integrated two-server Windows Server 2022 lab covering identity, Group Policy, network services, deployment, certificate services, file services, remote access, storage and performance monitoring. My focus is on service dependencies, configuration verification and evidence-based troubleshooting rather than treating a configured feature as proof of operational readiness.

## Project at a glance

| 2 Windows servers | 2 active DHCP scopes | 50/50 DHCP load balance | 4 WDS install images |
| :---: | :---: | :---: | :---: |
| 14 OU entries | 6 computer objects | 3 issued certificates | 15 original artifacts reviewed |

**Tools and technologies:** Windows Server 2022 · Hyper-V network adapters · AD DS · Group Policy · DNS · DHCP · DFS · AD CS · RRAS/VPN · WDS · iSCSI · Data Deduplication · WSUS · Performance Monitor · PowerShell

## Architecture

![Logical two-server architecture](assets/architecture.svg)

Server1 is the primary domain controller and the only global catalog listed in the source. Server2 is a domain member, not a second domain controller. Both use Hyper-V network adapters in the reports. The internal lab network contains a DHCP partner relationship, DNS secondary zones, shared file targets and an iSCSI connection. The architecture is a logical reconstruction from the exports, not a physical topology diagram.

## Phase 1 — Identity and policy administration

- Created an AD structure with 14 OU entries, including the Domain Controllers OU, user and workstation containers, server role subdivisions, departmental and geographical OUs.
- Reviewed six user records and six enabled computer objects (two servers and four workstation objects). Computer objects alone do not prove that all endpoints joined and authenticated successfully.
- Confirmed domain and forest functional levels were Windows Server 2016, independently of the Windows Server 2022 operating-system version.
- Reviewed four AD sites. Only the default site lists a server; the three additional site objects do not demonstrate functioning multisite replication.
- Reviewed group membership and computer Resultant Set of Policy (RSoP).

### Manufacturing Group Policy

The original GPO-Mfg HTML report shows a linked, enabled GPO. Computer RSoP lists it as applied to Server2 in the Manufacturing OU. Settings include a 40,960 KB System event log limit, a Spooler startup registry value of 2, Control Panel restrictions, calculator application restriction and a configured wallpaper path. User-side enforcement was not independently demonstrated.

Certificate AutoEnroll and default domain policies appear in the computer RSoP. This evidence distinguishes policy definition, linkage and computer application.

## Phase 2 — DNS and DHCP infrastructure

### DNS

Server1's report lists AD-integrated primary zones, including the domain, its forest locator zone, an additional forward zone and the internal reverse zone; it also lists a forwarder. Server2 lists secondary zones for the additional forward zone and the internal reverse zone. LDAP and Kerberos SRV records, PTR records and other DNS records are present. Zone transfer completion and client resolution testing are not retained.

DNS scavenging was disabled; the GlobalNames feature was disabled. These are observed settings, not automatically defects.

### DHCP

| Configured scope | Address range | Lease | State |
| --- | --- | --- | --- |
| Manufacturing LAN | 172.16.5.1–172.16.5.254 | 8 days | Active |
| Sales LAN | 192.168.255.100–192.168.255.200 | 4 days | Active |

The export records an inactive printer reservation, two exclusion entries, DHCP server authorization and DHCP option 60 (PXEClient). The Sales scope was included in an authenticated DHCP failover relationship between Server1 and Server2. Load balance was 50/50, state Normal and maximum client lead time one hour; automatic state transition was disabled.

The Manufacturing scope is not listed in the relationship. The Normal snapshot establishes configured relationship state, not successful client failover during a server outage.

### Legacy WINS

The statistics export recorded three communication failures, zero partner replications and failed database retrieval for both servers. This is an unresolved operational issue, not successful replication. The exact cause was not established; the runbook records proposed diagnostic and validation steps.

## Phase 3 — PKI and remote access

The CA export contains four rows: one CA certificate and three issued certificates using Directory Email Replication, Domain Controller Authentication and Kerberos Authentication templates. The portfolio excludes certificate bodies, serial numbers, thumbprints, request data and identity details.

The remote access export shows VPN Installed, Windows authentication, DHCP-based address assignment and a listed SSL certificate. DirectAccess and site-to-site VPN were Uninstalled. The connection details section returned no entries, so actual remote client connection and resource access are not claimed.

## Phase 4 — File services and storage

### DFS namespace and replication

The Domain V2 namespace was Online. Three logical share paths were listed with four Online targets, including two server targets for share3. The Share3RG replication folder reported Normal state. These are configuration and health observations; replication backlog, actual file convergence and failover behavior remain to be tested.

### iSCSI and Data Deduplication

Server2 reported a connected iSCSI session to a target on Server1 and an NTFS X: data volume of approximately 50 GiB. Deduplication status included a dedup mode but zero optimized files and zero savings; no completed optimization, garbage-collection or scrubbing job result was returned. No storage saving is claimed.

## Phase 5 — Deployment and update services

The Windows Deployment Services export lists one enabled x64 Windows Setup boot image and four enabled Windows Server 2022 installation images: Standard, Standard Core, Datacenter and Datacenter Core. PXE option 60 is present. A completed client PXE installation was not captured.

The WSUS report contains an empty synchronization section and automatic synchronization False. This is an incomplete validation point: successful synchronization, patch distribution and client compliance were not demonstrated.

## Phase 6 — Monitoring and performance baseline

Two original Performance Monitor screenshots captured total processor time over 100 seconds each.

| Server | Mean CPU | Maximum CPU | Minimum CPU |
| --- | ---: | ---: | ---: |
| Server1 | 0.993% | 8.173% | 0.000% |
| Server2 | 0.850% | 7.698% | 0.000% |

The values are transcribed from the reviewed screenshots, not newly collected measurements. These short CPU samples cannot establish production capacity or sustained performance. The raw screenshots have not been uploaded.

![Reconstructed CPU baseline comparison](assets/performance-baseline.svg)

[Baseline values (CSV)](evidence/performance-baseline.csv)

## Troubleshooting and operational acceptance

| Evidence | Interpretation | Next validation |
| --- | --- | --- |
| WINS: 3 communication failures; 0 replications | Unresolved partner communication | Service, TCP 42, firewall, partner configuration and record replication |
| DHCP failover Normal, 50/50 | Healthy observed relationship, outage untested | Controlled client renewal and partner outage |
| Computer GPO applied | Computer policy application evidenced | Test user restrictions and event logs |
| DFS targets Online, replication folder Normal | Namespace and folder state observed | File convergence and backlog |
| iSCSI connected, dedup savings 0 | Storage connectivity observed, optimization unproven | Eligible test data and job history |
| WDS enabled images | Image inventory available | PXE and end-to-end deployment |
| VPN Installed, no connection details | Configured role, client access unproven | Auth, certificate trust and client connectivity |
| WSUS sync empty; automatic sync False | Update synchronization unverified | Service, upstream connectivity and synchronization history |

The proposed diagnostic checks are not historical execution claims. The [troubleshooting runbook](docs/troubleshooting-runbook.md) explains each issue, investigation path and acceptance criteria.

## Evidence and reproducibility

- [Evidence inventory — all 15 original artifacts reviewed](docs/evidence-inventory.md)
- [Selected privacy-safe report excerpts](evidence/selected-report-excerpts.txt)
- [Original screenshot values transcribed into CSV](evidence/performance-baseline.csv)
- [Troubleshooting and validation runbook](docs/troubleshooting-runbook.md)
- [PowerShell read-only server review](scripts/review-local-server.ps1) — a newly assembled reference, not an original executed script; not tested against the live lab.

## Skills demonstrated

Windows infrastructure administration, AD and GPO interpretation, network-service configuration, DHCP redundancy, certificate and remote-access configuration review, DFS and storage administration, deployment image management, performance monitoring, troubleshooting analysis, validation planning and technical documentation.

## Scope and evidence limitations

This is academic lab work, not a production implementation. The source exports contain sensitive identifiers and certificate data; the public repository uses selective excerpts and summaries rather than raw dumps. No new live tests were performed during preparation of this portfolio. Outstanding validation is explicitly recorded rather than reported as completed.

## Languages, tools and evidence status

**Languages and file formats:** PowerShell, CSV, SVG, Markdown.

Original report inventory (15 artifacts), selected privacy-safe excerpts and two measured CPU baseline rows; reconstructed architecture and performance diagrams. The diagnostic script is a new read-only reference, not live tested. Raw source reports are withheld for privacy.
