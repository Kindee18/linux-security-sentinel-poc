.PHONY: audit test help

help:
	@echo "Secure-Host-Sentinel: Automated Linux Hardening"
	@echo ""
	@echo "Usage:"
	@echo "  make audit    Run the full security audit and hardening sweep"
	@echo "  make test     Run syntax verification on the Bash script"

audit:
	@echo "[START] Starting Secure-Host-Sentinel..."
	@bash scripts/harden.sh

test:
	@echo "[SETUP] Verifying script syntax..."
	@bash -n scripts/harden.sh
	@echo "[SUCCESS] Syntax verified."
