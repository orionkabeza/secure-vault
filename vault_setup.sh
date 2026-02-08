#!/usr/bin/env bash
 vault_dir="/secure/secure_vault"
mkdir -p "$vault_dir"
echo "ENCRYPTION KEYS" > "$vault_dir/keys.txt"
echo "CONFIDENTIAL INFORMATION" > "$vault_dir/secrets.txt"
echo "SYSTEM LOGS" > "$vault_dir/logs.txt"

echo "Vault Initialization completed successfully in $vault_dir"

ls -l "$vault_dir"
