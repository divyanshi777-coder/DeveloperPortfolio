#!/bin/bash

# Author: Divyanshi Pal

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Divyanshi Pal"
echo "Roll Number: 2601730138"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
echo "--------------------------------------"

lscpu | grep "Model name"
lscpu | grep "^CPU(s):"

echo ""
echo "MEMORY INFORMATION"
echo "--------------------------------------"

free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
echo "--------------------------------------"

ps aux --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"
