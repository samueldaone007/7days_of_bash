#!/bin/bash

#this just says hello to the terminal
echo "Hello Bash!"

echo 
echo --------------------
echo Variable Declaration
echo --------------------
echo

name="sam"

echo "Oh! Hi there $name"


echo 
echo --------------------
echo Adding two numbers
echo --------------------
echo 

a=2
b=5
c=$(( a+b ))

echo $c

echo 
echo ------------------------
echo Using Built-In Variables
echo ------------------------
echo 

echo "This is the user: $(whoami)"
echo "The directory we are in is $(pwd)"
echo -e "This is bash version\n
----------------------------------------------------------------\n
$(bash --version)\n
----------------------------------------------------------------"

echo
echo ------------------------
echo Using Wildcards
echo ------------------------
echo

echo "List of all files in practice that are yml"
declare -a array
mapfile -t array < <(ls ~/practice/*.yml)
echo "${array[*]}"
