#!/bin/bash

# Author: Student
# Project: Beginner Developer Ecosystem Portfolio

echo "======================================"
echo "         SYSTEM INFORMATION"
echo "======================================"

read -r -p "Enter your name: " student_name
read -r -p "Enter your roll number: " roll_number

echo ""
echo "Student Name: $student_name"
echo "Roll Number: $roll_number"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"

cpu_model=$(lscpu | grep "Model name:" | sed 's/^[^:]*: *//')
cpu_cores=$(lscpu -p=CORE | awk -F, '!/^#/ {print $1}' | sort -u | wc -l)

echo "CPU Model: $cpu_model"
echo "CPU Cores: $cpu_cores"

echo ""
echo "---------- MEMORY INFORMATION ----------"

free -h | awk 'NR==2 {
    print "Total RAM: " $2
    print "Used RAM: " $3
}'

echo ""
echo "---------- TOP 3 PROCESSES ----------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "======================================"
echo "Report generated successfully."
