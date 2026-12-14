# Troubleshooting and validation runbook

This runbook separates **observed evidence** from **proposed diagnostic steps**. The steps below were assembled after the lab; they are not a claim that the commands were previously executed or that all issues were resolved. Use only in an authorized environment.

## 1. WINS partner communication failure — observed unresolved

Evidence: file3.txt records three communication failures, zero replications, and failed database retrieval on both servers. A successful command exit in the statistics query does not establish replication health.

Diagnostic approach: check WINS service state on both servers, address configuration, TCP 42 reachability from the partner, firewall policy, push/pull partner configuration and event logs. Verify with a controlled record registration and replication test. WINS is a legacy technology; prefer DNS for new designs. Root cause and fix are not established.

## 2. DHCP redundancy — configured, failover test outstanding

Evidence: file2.txt shows Normal state, 50/50 load balance for Sales scope, authorization true and authentication enabled. Manufacturing scope is not listed in the failover relationship.

Diagnostic approach: inspect scope utilization, partner reachability, DHCP authorization and event logs. Test a client lease and renewal on each partner in an isolated maintenance window, including controlled service interruption and recovery. Do not force state transitions without reviewing lease and MCLT implications.

## 3. DNS and domain policy — configuration evidence

Evidence: LDAP/Kerberos SRV records, reverse records and computer RSoP are present. DNS scavenging and GlobalNames disabled; no failure is established from these settings alone.

Diagnostic approach: resolve the domain's SRV records using the internal DNS service, check client DNS settings, domain controller discovery and time synchronization. Compare applied and intended policy with gpresult and Group Policy event logs; check OU links and filtering. Validate user-side restrictions with an appropriate test user rather than assuming computer RSoP proves them.

## 4. DFS / iSCSI / deduplication — configuration vs actual workload

Evidence: DFS namespace and four folder targets Online, replication folder Normal; iSCSI connected, NTFS X: present; dedup reports zero optimized files/savings.

Diagnostic approach: validate referrals, share access, replication backlog and a controlled test file. Check iSCSI session, volume status and storage events. Inspect dedup schedules, job history and eligible test files before claiming savings. Avoid destructive storage repairs.

## 5. WDS and VPN — acceptance tests pending

Evidence: one boot and four install images enabled; PXE option 60 configured; VPN installed with Windows authentication and DHCP assignment; no VPN connection details.

Diagnostic approach: validate PXE boot on a lab client, DHCP/PXE dependencies, image selection, network driver availability and deployment completion. For VPN, check certificate validity and trust, authentication logs, address assignment and permitted resource access. No client deployment or VPN session is proven by inventory alone.

## 6. WSUS — synchronization not verified

Evidence: automatic synchronization False, synchronization section empty. Neither successful synchronization nor a precise failure cause is established.

Diagnostic approach: inspect WSUS service/console state, upstream source, proxy/network reachability, product/classification selections, update logs and synchronization history. Confirm a successful controlled sync before validating client reporting.

## 7. Performance baseline

Evidence: two 100-second CPU samples, mean 0.993% and 0.850%, max 8.173% and 7.698%. These are short captured windows, not sustained load tests. Compare with a longer workload-specific baseline, memory, disk latency and network counters before diagnosing performance bottlenecks.

[Evidence inventory](evidence-inventory.md) · [Baseline CSV](../evidence/performance-baseline.csv)
