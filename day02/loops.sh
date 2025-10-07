#!/bin/bash

# For Loop

<< task
$1 is folderName
$2 is start range
$3 is end range
task

for ((num=$2; num<=$3; num++));
do
	mkdir "$1$num"
done

val=0
while [[ $((val % 2)) -eq 0 && $val -le 10 ]]
do
	echo "$val"
	val=$((val+1))
done

# rm -r $1*

