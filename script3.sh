#!/bin/bash

directories=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "===== System Directory Audit ====="
echo ""

for dir in "${directories[@]}"
do
    if [ -d "$dir" ]
    then
        permissions=$(ls -ld "$dir" | awk '{print $1, $3, $4}')
        dir_size=$(du -sh "$dir" 2>/dev/null | cut -f1)

        echo "Directory : $dir"
        echo "Permissions: $permissions"
        echo "Size      : $dir_size"
        echo "----------------------------------"
    else
        echo "Directory : $dir (not found)"
        echo "----------------------------------"
    fi
done

echo ""
echo "===== Git Configuration Check ====="
echo ""

system_git="/etc/gitconfig"
user_git="$HOME/.gitconfig"

if [ -f "$system_git" ]
then
    perms=$(ls -l "$system_git" | awk '{print $1}')
    echo "System Git config found: $system_git"
    echo "Permissions: $perms"

elif [ -f "$user_git" ]
then
    perms=$(ls -l "$user_git" | awk '{print $1}')
    echo "User Git config found: $user_git"
    echo "Permissions: $perms"

else
    echo "No Git configuration file found."
fi