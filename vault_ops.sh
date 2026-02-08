#!/usr/bin/env bash

vault_dir="/secure/secure_vault"

while true; do
echo -e "\n ...........Secure Vault Operations............."
echo "1. Add Secret"
echo "2. Update Secret"
echo "3. Add Log Entry"
echo "4. Access Keys"
echo "5. Exit"
read -p "Choose an option: " opt

case $opt in 
1) 
 read -p "Enter secret to add: " secret
echo "$secret" >> "$vault_dir/secrets.txt"
;;
2)
read -p "Search for: " search
read -p "Replace with: " replace
if 
grep -q "$search" "$vault_dir/secrets.txt"; then
sed -i "s/$search/$replace/g" "$vault_dir/secrets.txt"
echo "Secret updated"
else 
echo "No match found"
fi
;;
3) read -p "Log message: "log_msg
echo "$(date): $log_msg" >> "$vault_dir/logs.txt"
;;
4)
echo "ACCESS DENIED 🚫"
;;
5)
exit 0
;;
*)
echo "Invalid option."
;;
esac
done
