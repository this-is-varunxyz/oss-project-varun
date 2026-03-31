#!/bin/bash

package_name="git"

echo "Checking if '$package_name' is installed..."

if pacman -Q "$package_name" &>/dev/null
then
    echo "✔ $package_name is already installed."

    echo ""
    echo "Package details:"
    pacman -Qi "$package_name" | grep -E 'Version|URL|Installed Size'
else
    echo "✘ $package_name is not installed."
    echo "Install it using: sudo pacman -S $package_name"
fi

echo ""

case "$package_name" in
    httpd|apache2)
        echo "Apache is a widely used web server." ;;
    mysql|mysql-server)
        echo "MySQL is a popular open-source database." ;;
    git)
        echo "Git was created by Linus Torvalds for version control." ;;
    vlc)
        echo "VLC supports almost all media formats." ;;
    firefox)
        echo "Firefox is an open-source web browser." ;;
    *)
        echo "This package belongs to the open-source ecosystem." ;;
esac