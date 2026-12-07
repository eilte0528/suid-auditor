# SUID Privilege Escalation Auditor

A lightweight Bash security tool that builds a baseline of trusted SUID binaries in `/usr/bin` and alerts you if any unauthorized SUID binary appears.

## Concepts Practiced
- **Linux Privilege Escalation Auditing (`find -perm -4000`):** Locating binaries with the SUID bit set that execute with elevated (root) privileges.
- **Baseline Diffing (`grep -Fxvf`):** Comparing live scan results against a trusted safe list to isolate exact, unauthorized additions.
- **Empty-String Validation (`-z`):** Triggering clean pass/fail security alerts based on whether any rogue binaries were captured.

## Usage

Make the script executable:
```bash
chmod +x suid_audit.sh
