#!/bin/bash
echo "=== System Health Check: $(date) ===" >> ~/server_report.log
df -h / | awk 'NR==2 {print "Disk Usage: " $5}' >> ~/server_report.log
free -h | awk 'NR==2 {print "Available RAM: " $7}' >> ~/server_report.log
systemctl is-active nginx | awk '{print "Nginx Status: " $1}' >> ~/server_report.log
echo "---" >> ~/server_report.log
