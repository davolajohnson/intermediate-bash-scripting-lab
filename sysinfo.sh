#!/bin/bash

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
  echo "System Information Tool"
  echo "Usage: ./sysinfo.sh"
  echo "Displays system info, disk usage, current users, and top CPU processes."
  exit 0
fi

timestamp() {
  echo "Generated on: $(date)"
  echo "----------------------------------"
}

while true
do
  clear
  echo "=================================="
  echo "      System Information Tool"
  echo "=================================="
  echo "1: Show System Info"
  echo "2: Show Disk Usage"
  echo "3: Show Current Users"
  echo "4: Show Top Processes"
  echo "5: Exit"
  echo "=================================="

  read -p "Enter your choice: " choice

  if [[ "$choice" == "1" ]]; then
    echo "----- System Info -----"
    timestamp
    echo "Operating System:"
    sw_vers 2>/dev/null || cat /etc/os-release
    echo ""
    echo "Hostname: $(hostname)"
    echo "Kernel Version: $(uname -r)"
    echo "Uptime: $(uptime)"
    read -p "Press Enter to return to the menu..."

  elif [[ "$choice" == "2" ]]; then
    echo "----- Disk Usage -----"
    timestamp
    df -h
    read -p "Press Enter to return to the menu..."

  elif [[ "$choice" == "3" ]]; then
    echo "----- Current Users -----"
    timestamp
    who
    echo ""
    echo "Running Applications/Processes:"
    ps aux | head -n 10
    read -p "Press Enter to return to the menu..."

  elif [[ "$choice" == "4" ]]; then
    echo "----- Top 5 CPU-Intensive Processes -----"
    timestamp
    printf "+--------+----------+--------+----------------+\n"
    printf "| PID    | User     | CPU%%   | Command        |\n"
    printf "+--------+----------+--------+----------------+\n"
    ps -eo pid,user,%cpu,comm -r | head -n 6 | tail -n 5 | while read pid user cpu command
    do
      printf "| %-6s | %-8s | %-6s | %-14s |\n" "$pid" "$user" "$cpu" "$command"
    done
    printf "+--------+----------+--------+----------------+\n"
    read -p "Press Enter to return to the menu..."

  elif [[ "$choice" == "5" ]]; then
    echo "Goodbye!"
    exit 0

  else
    echo "Invalid option. Please choose 1, 2, 3, 4, or 5."
    read -p "Press Enter to return to the menu..."
  fi
done