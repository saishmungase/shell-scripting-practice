#!/bin/bash

read -p "Enter UserName : " username

echo "you entered $username"

# To add the users

sudo useradd -m  $username

echo "New User Added"

