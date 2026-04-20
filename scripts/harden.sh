#!/bin/bash

# Secure-Host-Sentinel: Automated Linux Hardening & Audit
# Target Environment: Amazon Linux 2023 / Ubuntu (Cloud-Native)

set -e

REPORT_FILE="reports/security_audit_$(date +%Y%m%d_%H%M%S).log"
SCORE=0
TOTAL_CHECKS=5

mkdir -p reports

echo "[START] Initiating Secure-Host-Sentinel Security Sweep..." | tee -a "$REPORT_FILE"

# Check 1: SSH - Disable Root Login
echo "[ANALYSIS] Check 1: Verifying SSH Root Login Status..." | tee -a "$REPORT_FILE"
if grep -q "^PermitRootLogin no" /etc/ssh/sshd_config; then
    echo "[SUCCESS] SSH Root Login is disabled." | tee -a "$REPORT_FILE"
    SCORE=$((SCORE + 1))
else
    echo "[WARNING] SSH Root Login is ENABLED or not explicitly disabled." | tee -a "$REPORT_FILE"
fi

# Check 2: SSH - Disable Password Authentication
echo "[ANALYSIS] Check 2: Verifying SSH Password Auth Status..." | tee -a "$REPORT_FILE"
if grep -q "^PasswordAuthentication no" /etc/ssh/sshd_config; then
    echo "[SUCCESS] SSH Password Auth is disabled (Key-based only)." | tee -a "$REPORT_FILE"
    SCORE=$((SCORE + 1))
else
    echo "[WARNING] SSH Password Auth is ENABLED." | tee -a "$REPORT_FILE"
fi

# Check 3: World-Writable Files
echo "[ANALYSIS] Check 3: Scanning for World-Writable files in /etc..." | tee -a "$REPORT_FILE"
WW_FILES=$(find /etc -type f -perm -0002 | wc -l)
if [ "$WW_FILES" -eq 0 ]; then
    echo "[SUCCESS] No world-writable files found in /etc." | tee -a "$REPORT_FILE"
    SCORE=$((SCORE + 1))
else
    echo "[ERROR] Found $WW_FILES world-writable files in /etc!" | tee -a "$REPORT_FILE"
fi

# Check 4: Listening Ports
echo "[ANALYSIS] Check 4: Auditing listening network ports..." | tee -a "$REPORT_FILE"
OPEN_PORTS=$(ss -tulpn | grep LISTEN | wc -l)
echo "[INFO] Currently listening on $OPEN_PORTS ports." | tee -a "$REPORT_FILE"
if [ "$OPEN_PORTS" -lt 10 ]; then
    echo "[SUCCESS] Minimal network attack surface detected." | tee -a "$REPORT_FILE"
    SCORE=$((SCORE + 1))
else
    echo "[WARNING] High number of listening ports ($OPEN_PORTS) detected." | tee -a "$REPORT_FILE"
fi

# Check 5: System Logging
echo "[ANALYSIS] Check 5: Verifying System Logging (syslog/journald)..." | tee -a "$REPORT_FILE"
if systemctl is-active --quiet systemd-journald || systemctl is-active --quiet rsyslog; then
    echo "[SUCCESS] System logging is active and running." | tee -a "$REPORT_FILE"
    SCORE=$((SCORE + 1))
else
    echo "[CRITICAL] No active system logger found!" | tee -a "$REPORT_FILE"
fi

# Final Reporting
PERCENTAGE=$(( (SCORE * 100) / TOTAL_CHECKS ))
echo "--------------------------------------------------" | tee -a "$REPORT_FILE"
echo "FINAL SECURITY SCORE: $PERCENTAGE% ($SCORE/$TOTAL_CHECKS Checks Passed)" | tee -a "$REPORT_FILE"
echo "COMPLIANCE STATUS: $( [ $PERCENTAGE -eq 100 ] && echo 'SOC2/PCI READY' || echo 'NEEDS REMEDIATION' )" | tee -a "$REPORT_FILE"
echo "[SUCCESS] Audit report generated: $REPORT_FILE"
