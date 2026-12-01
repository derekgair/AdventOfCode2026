cat input1.txt | sort -n | uniq -c | sort -rn | head -3 | while read _ line; do if [[ $a -eq 0 ]] ; then let a=1; fi; echo "$a * $line = $((a=a*line))"; done;
