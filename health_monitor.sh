while true; do
	echo "--- $(date '+%Y-%m-%d %H:%M:%S') ---" >> ~/health_log.txt
	echo "CPU: $(top -bn1 | grep 'Cpu(s)' | awk '{print $8}' | awk '{print 100-$1}')% used" >> ~/health_log.txt
	echo "Memory: $(free -h | awk '/^Mem:/ {print $3}')" >> ~/health_log.txt
	echo "Disk: $(df -h --local / | awk 'NR==2 {print $5}')" >> ~/health_log.txt
	echo "" >> ~/health_log.txt
	sleep 10
done
