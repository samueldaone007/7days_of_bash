#!/bin/bash

a=sammy

word=${#a}
 
i=1
for letter in $a; do
	echo {$a:-i}
	i=$i+1
	if (( $word-$i ))
		break;
	fi
