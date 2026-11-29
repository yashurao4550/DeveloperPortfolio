
#!/bin/bash
# Author: Yashu Yadav | Roll Number: 2601660041

# System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name        : Yashu Yadav"
echo "Roll Number : 2601660041"
echo "Date        : $(date)"


echo ""
echo "========== CPU INFORMATION =========="

lscpu | grep -E 'Model name|^CPU\(s\):|Core\(s\) per socket|Socket\(s\):'

echo ""
echo "========== MEMORY INFORMATION =========="

free -h | awk '/^Mem:/ {
    print "Total Memory : " $2
    print "Used Memory  : " $3
}'


echo ""
echo "========== TOP 3 CPU PROCESSES =========="

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"
