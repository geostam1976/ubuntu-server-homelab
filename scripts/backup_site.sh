#!/bin/bash
# Automated backup script for Nginx web root
tar -czvf ~/site_backup_$(date +%F).tar.gz /var/www/html
echo "Website backup completed successfully!"
