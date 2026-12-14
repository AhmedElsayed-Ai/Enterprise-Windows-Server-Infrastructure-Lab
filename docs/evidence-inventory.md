# Original submission evidence inventory

Ahmed Elsayed — Windows Server infrastructure academic lab, July 2026.
Reviewed all 15 entries in the supplied archive: 12 text exports, one HTML GPO report and two Performance Monitor screenshots. This inventory contains selected privacy-safe observations, not the full raw reports. Domain identifiers, user details, MAC addresses, SIDs, certificate bodies, thumbprints and GUIDs are excluded.

| Original artifact | Verified observations |
| --- | --- |
| file1.txt | Server1 primary domain controller, Server2 domain member; build 20348 on the DC; Windows 2016 domain/forest functional levels; one global catalog on Server1; Hyper-V network adapter descriptions; computer RSoP shows default policies and Certificate AutoEnroll on Server1, GPO-Mfg, default domain policy and Certificate AutoEnroll on Server2. |
| file2.txt | Two active IPv4 scopes, 8-day Manufacturing and 4-day Sales leases; one inactive printer reservation; DHCP option 60 PXEClient; authorized server; 50/50 load balance relationship for Sales scope in Normal state; authentication enabled, auto-state transition false, MCLT one hour; two exclusion entries; WDS one enabled x64 boot image and four enabled Windows Server 2022 installation images. |
| file3.txt | WINS service statistics: zero partner replications and three communication failures; both database retrievals failed; zero records displayed. |
| file4.txt | DNS zone and resource record exports, including LDAP/Kerberos SRV and reverse lookup PTR records; server scavenging disabled and GlobalNames disabled. |
| file5.txt | VPN installed, Windows authentication, DHCP assignment, SSL certificate listed; DirectAccess and site-to-site VPN uninstalled; no connection details returned. |
| file6.txt | Domain V2 DFS namespace Online; three logical shares and four online folder targets, including two targets for share3; Share3RG folder state Normal. |
| file7.txt | Fourteen OU entries including the Domain Controllers OU; Users, Workstations, Servers, department and geographical sub-OUs; group-membership export. |
| file8.txt | Six user records (three built-in and three named lab users); six enabled computer objects (two servers and four workstation objects); shared-printer and block-inheritance sections contain no returned entries. |
| file9.txt | Four AD site objects including the default site; three additional sites have no servers/subnets or links listed; default IP site link contains only default site, cost 100, interval 90 minutes; no trust entries returned. |
| file10.txt | Server2 iSCSI connected; NTFS X: approximately 50 GiB; volume HealthStatus numeric 0; deduplication mode recorded, zero optimized files and zero savings; no last job results. |
| file11.txt | WSUS synchronization section empty; automatic synchronization False. |
| certificates.txt | Four CA database rows: one CA certificate and three issued certificates (Directory Email Replication, Domain Controller Authentication, Kerberos Authentication). |
| GPO-Mfg.html | GPO enabled and linked to Manufacturing OU, link enabled and not enforced; System log max 40960 KB, Spooler Start value 2, Control Panel access prohibited, calc.exe listed as disallowed application, wallpaper registry setting configured. |
| server1baseline.png | Total processor time, duration 1:40, mean 0.993%, maximum 8.173%, minimum 0.000%. |
| server2baseline.png | Total processor time, duration 1:40, mean 0.850%, maximum 7.698%, minimum 0.000%. |

The two images were visually inspected. They are not included in this public upload; the baseline values are transcribed in the accompanying CSV. None of the source exports establishes a production SLA, successful failover under outage, complete PXE deployment, actual VPN client connection, DFS file convergence or WSUS synchronization.
