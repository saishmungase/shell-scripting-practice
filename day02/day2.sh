#!/bin/bash

# This is Jetha Lal Ki Duniya
# Multiline Comment => 
<< comment
This is Multi
Line comment
comment
# Variables
name="jetha"

# for show variable and for use values
echo "Name is $name, and date is $(date)"
echo "Let me guess your name ?"
echo "Enter Your Name : "
read username

echo "Your Name is $username"

read -p "Are You Dumb : " response

echo "Ok So You Are $response "

<< comment
The Arguments we pass while entering the commands the first command is taken as $0 and then others are taken inc by 1
comment
echo "The $1 & $2 had come for the $0"
