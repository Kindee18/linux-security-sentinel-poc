# [GUARD] Secure-Host-Sentinel: Automated Linux Hardening

## Project Overview
This PoC demonstrates an **Automated Linux Security & Audit Utility** designed for the high-security requirements of the Fintech industry (SOC2/PCI compliance).

The utility provides a "Self-Service Security Sweep" that identifies and enforces foundational Linux hardening—specifically designed to reduce the manual toil of preparing cloud hosts for production financial workloads.

## [FEATURE] The Edge: Why This Matters for Method Financial
*   **Compliance-as-Code:** Automatically generates security evidence logs suitable for SOC2 evidence collection.
*   **Foundational Hardening:** Targets the core of the cloud (the Linux OS), ensuring that microservices run on a verified, secure host.
*   **Pure System Depth:** Moves beyond high-level languages to show mastery of the Linux environment via Bash automation.

## [STACK] Technical Stack
*   **Language:** Bash (Pure Shell Script)
*   **Target OS:** Amazon Linux 2023 / Ubuntu / CentOS
*   **Audit Standard:** CIS Benchmarks / NIST 800-53 (Subset)
*   **Management:** Makefile

## [START] How It Works
1.  **Audit:** The script performs a 5-point sweep of SSH configurations, file permissions, and network listeners.
2.  **Verify:** It uses native Linux utilities (`grep`, `ss`, `find`, `systemctl`) to gather real-time security data.
3.  **Score:** The utility calculates a "Security Readiness Score" based on passing checks.
4.  **Report:** A timestamped audit log is generated, providing a permanent record for compliance teams.

## [SETUP] Local Verification
You can run the audit locally on any Linux-based host:
```bash
# Verify the script syntax
make test

# Run the security sweep
make audit
```

---
**Built for the Method Financial Platform Engineering Team.**
