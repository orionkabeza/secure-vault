#!/usr/bin/env bash

vault_dir="/secure/secure_vault"
report="$vault_dir/vault_report.txt"
echo "Vault Audit Report - $(date)" > "$report"
echo ".............." >> "$report"
for file in "$vault_dir"/*; do
# skip the report file itself 
if [[ "$file" == *"$report"* ]]; then continue; fi
fname=$(basename "$file")
fsize=$(stat -c%s "$file")
fmod=$(stat -c%y "$file")
fperm=$(stat -c%a "$file")

{
echo "File: $fname"
echo "Size: $fsize bytes"
echo "Modified: $fmod"
echo "Permissions: $fperm"
} >> "$report"

if [ "$fperm" -gt 644 ]; then
echo "⚠️ SECURITY RISK DETECTED" >> "$report"
fi
echo "........................................." >> "$report"
done

echo "Audit coompleted. Report has been saved to $report."
