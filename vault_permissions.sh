#!/usr/bin/env bash
vault_dir="/secure/secure_vault"
if [ ! -d "$vault_dir" ]; then
echo "Error: $vault_dir does not exist"
exit 1
fi

update_perm() {
local file=$1
local default=$2

echo "Current permissions for $file: "
ls -l "$vault_dir/$file"

read -p "Do you want to update permissions for $file? (yes/no): " choice
if [[ "$choice" == "yes" ]]; then
read -p "Enter new permission for $file (e.g., 600): " new_perm
chmod "$new_perm" "$vault_dir/$file"
else
echo "Applying default ($default)..."
chmod "$default" "$vault_dir/$file"
fi
}

update_perm "keys.txt" "600"
update_perm "secrets.txt" "640"
update_perm "logs.txt" "644"

echo -e "\nFinal Permissions: "
ls -l "$vault_dir"
