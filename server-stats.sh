#!/bin/bash

echo -e "\n ----- Info System ----- "
lsb_release -a | sed '$d'
uptime
who

echo -e "\n ----- Total CPU usage ----- "
# one line solution
#top -b -n 1 | grep "%Cpu" | awk -F '[ ,]+' '{printf "%.1f%% Total CPU usage\n", 100 - $8}'
# readable solution
freeCPU=$(top -b -n 1 | grep "%Cpu" | awk -F '[ ,]+' '{print $8}')
usedCPU=$(echo  "100 - $freeCPU" | bc)
echo "Total CPU used: $usedCPU% (across all threads)"

echo -e "\n ----- Total memory usage ----- "
line=$(top -b -n 1 | grep "MiB Mem")
total=$(echo "$line" | awk '{print $4}')
free=$(echo "$line" | awk '{print $6}')
used=$(echo "$line" | awk '{print $8}')
usedPercent=$(echo "scale=2; $used*100/$total" | bc)
cache=$(echo "$line" | awk '{print $10}')
echo "Free memory: $free MiB, Used memory: $used MiB ($usedPercent%), Buff/Cache: $cache MiB"
echo "Used memory: $used MiB ($usedPercent%)"
echo "Buff/Cache: $cache MiB"
usedTotal=$(awk "BEGIN {print $used+$cache}")
usedTotalMemoryPercent=$(echo "scale=2; ($used+$cache)*100/$total" | bc)
echo "Total memory used: $usedTotal MiB, $usedTotalMemoryPercent% (used + cache)"


echo -e "\n ----- Total disk usage ----- "
disk=$(df -h | grep "^/dev/")
totalDisk=$(echo "$disk" | awk '{print $2}')
usedDisk=$(echo "$disk" | awk '{print $3}')
freeDisk=$(echo "$disk" | awk '{print $4}')
usedDiskPercent=$(echo "$disk" | awk '{print $5}')
echo "Total disk: $total, Free disk: $freeDisk, Used disk: $usedDisk ($usedDiskPercent)"
echo "Free disk: $freeDisk"
echo "Used disk: $usedDisk ($usedDiskPercent)"

echo -e "\n ----- Top 5 processes by CPU usage  ----- "
ps aux | { head -n 1; tail -n +2 | sort -k 3 -n -r | head -n 5; }

echo -e "\n ----- Top 5 processes by memory usage  ----- "
ps aux | { head -n 1; tail -n +2 | sort -k 4 -n -r | head -n 5; }
