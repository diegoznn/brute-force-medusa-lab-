#!/bin/bash

TARGET_IP="$1"

if [ -z "$TARGET_IP" ]; then
    echo "Uso: $0 <IP_ALVO>"
    exit 1
fi

echo "[*] Enumerando usuários SMB em $TARGET_IP..."
nmap -p 139,445 --script smb-enum-users "$TARGET_IP" -oN "smb_users_${TARGET_IP}.txt"