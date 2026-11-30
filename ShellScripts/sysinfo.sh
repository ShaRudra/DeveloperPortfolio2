
#!/bin/bash

# Author: Rudra
# Purpose: Generate a system information report

read -r -p "Enter your name: " STUDENT_NAME
read -r -p "Enter your roll number: " ROLL_NUMBER

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

echo "Name: $STUDENT_NAME"
echo "Roll Number: $ROLL_NUMBER"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"

CPU_MODEL=$(powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor).Name" | tr -d '\r')
CPU_THREADS=$(powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor).NumberOfLogicalProcessors" | tr -d '\r')

echo "CPU Model: $CPU_MODEL"
echo "Number of CPU Threads: $CPU_THREADS"

echo ""
echo "---------- MEMORY INFORMATION ----------"

RAM=$(powershell.exe -NoProfile -Command "[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)" | tr -d '\r')

echo "Total Physical Memory: $RAM GB"

echo ""
echo "---------- TOP 3 PROCESSES ----------"

powershell.exe -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 ProcessName,Id,CPU | Format-Table -AutoSize"

echo "========================================"
echo "Report generated successfully!"
echo "========================================"
