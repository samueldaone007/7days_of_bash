#!/bin/bash

read -p "Username: " username
read -p "Full name: " full_name
read -sp "Password: " password
echo

if id "$username" &>/dev/null; then
    echo "Error: User '$username' already exists."
    exit 1
fi

sudo useradd -m -s /bin/bash -c $"$fullname" "$username"
echo "$username:$password" | sudo chpasswd
