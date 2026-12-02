d=$(cat input.txt); 
e="${d//[^"r"]/}${d//[^"v"]/}${d//[^"b"]/}${d//[^"g"]/}${d//[^"y"]/}${d//[^"o"]/}"
for ((t=0,l=1,i=0; i<${#e}; i++)); do c=${e:i:1}; p=$(expr index "roygbv" "$c"); echo "$c -> $p" ; if [[ $p -gt $l ]] ; then let m=p-l; else let m=p-l+6;fi; echo $m; let t=t+m; let l=p; done; echo "total: $t";

