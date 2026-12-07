#!/bin/bash

BASELINE="baseline.txt"
CURRENT="current_scan.txt"

if [ "$1" == "init" ]; then
    find /usr/bin -perm -4000 2>/dev/null | sort > "$BASELINE"
    echo "[+] Safe list saved to $BASELINE"
elif [ "$1" == "audit" ]; then
    if [ ! -f "$BASELINE" ]; then
        echo "Error: No baseline found. Run './suid_audit.sh init' first."
        exit 1
    fi

    find /usr/bin -perm -4000 2>/dev/null | sort > "$CURRENT"
    NEW_FILES=$(grep -Fxvf "$BASELINE" "$CURRENT")

    if [ -z "$NEW_FILES" ]; then
        echo "[+] Clean: No unauthorized SUID binaries found."
    else
        echo "[!] ALERT: Unauthorized SUID binary detected:"
        echo "$NEW_FILES"
    fi
else
    echo "Usage: ./suid_audit.sh [init|audit]"
    exit 1
fi
