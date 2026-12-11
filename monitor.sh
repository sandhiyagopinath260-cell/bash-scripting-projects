#!/bin/bash
while true; do
  clear
  echo "--- SYSTEM MONITOR ---"
  echo ""
  echo "CPU Usage:"
  top -bn1 | grep "Cpu(s)"
  echo ""
  echo "RAM Usage:"
  free -h
  echo ""
  echo "Disk Usage:"
  df -h
  echo ""
  echo "Top 5 Processes (Memory):"
  ps aux --sort=-%mem | head -n 6
  sleep 5
done
