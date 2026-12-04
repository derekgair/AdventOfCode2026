mapfile -t lines < $1
len=$(cat $1 | wc -l)
count=0;
for ((k=0;k!=$len;++k))
do
	for ((i=0;i!=$len;++i))
	do
		for ((j=i+1;j!=$len;++j))
		do
			for ((m=k;m!=$((len)) && i-m+k!=-1;++m))
			do

				if [[ "${lines[$k]:$i:1}" == "#" && "${lines[$m]:$j:1}" == "#" && "${lines[$((k+(j-i)))]:$((i-m+k)):1}" == "#" &&
 "${lines[$((m+(j-i)))]:$((j-m+k)):1}" == "#" ]]
				then
#				echo "($k,$i),($m,$j),($((k+(j-i))),$((i-m+k))),($((m+(j-i))),$((j-m+k))) $i,$j,$k,$m -> ${lines[$k]:$i:1}  ${lines[$m]:$j:1} ${lines[$((k+(j-i)))]:$((i-m+k)):1} ${lines[$((m+(j-i)))]:$((j-m+k)):1}"
#				echo "$i,$j,$k,$m"
				#echo  "${lines[$k]:$i:1}" - "${lines[$k]:$j:1}" - "${lines[$((k+j-i))]:$i:1}" - "${lines[$((k+j-i))]:$j:1}" 

					echo $((count++))
				fi
			done
		done
	done
done
echo "total:$count"
