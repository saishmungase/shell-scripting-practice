#!/bin/bash

<< disclaimer
This is just for Information purpose
disclaimer

# If and Else Sheet

read -p "Enter Your Name : " name

if [[ $name == "Saish" ]] ; then
	echo "Are Malik aap"
else
	echo "Tu kon hai be"
fi

read -p "Enter your Age : " age

if [[ $age > 18 ]]; then
	echo "Bachcha Bada Ho Gaya "
elif [[ $age == 18 ]]; then
	echo "Agle Saal Aaiyo"
elif [[ $age -ge 100 ]]; then # Grater than equal to 
	echo "Badmoshi Nai Mittar 🔫"
else
	echo "Tu abhi bhi bachcha hi hai"
fi
