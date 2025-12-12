#!/bin/bash

<< disclaimer
This is how we create function
disclaimer

read -p "Enter a Number : " n

# FIX 1: No spaces around '='
isPrime_val="true"

function check_prime(){
    # FIX 2: Start loop at 2 (not $2), run while num < n (not <=)
    for ((num=2; num<$n; num++));
    do
        # FIX 3: Use (( )) for math, and strict spacing
        if (( n % num == 0 ));
        then
            # Logic: If divisible, it is NOT prime
            isPrime_val="false"
            break
        fi
    done

    # FIX 4: Spaces required inside [[ ... ]]
    if [[ "$isPrime_val" == "true" ]];
    then
        echo "Ha $1 kahi pan takto, he tar prime aahe"
    else
        echo "Prime nhi ye be hya $1 samjava koni tari"
    fi
}

# This is Function Call chomu is attribute like $1
check_prime "chomu"
