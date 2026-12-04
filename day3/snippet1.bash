mapfile -t lines < $1
len=$(cat $1 | wc -l)
count=0;
for ((k=0;k!=$len;++k))
do
for ((i=0;i!=$len;++i))
do
	for ((j=i+1;j!=$len;++j))
	do
		if [[ "${lines[$k]:$i:1}" == "#" && "${lines[$k]:$j:1}" == "#" && "${lines[$((k+j-i))]:$i:1}" == "#" && "${lines[$((k+j-i))]:$j:1}" == "#" ]]
		then
		echo "$i,$j,$k"
		echo  "${lines[$k]:$i:1}" - "${lines[$k]:$j:1}" - "${lines[$((k+j-i))]:$i:1}" - "${lines[$((k+j-i))]:$j:1}" 

			echo $((count++))
		fi
	done
done
done
echo $count
