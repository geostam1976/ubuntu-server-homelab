# ubuntu-server-homelab

# Ubuntu Server Administration & Automation Home Lab

A hands-on system administration lab built on **Ubuntu Server (VirtualBox)** to practice core Linux server management, network security, web hosting, database administration, and task automation.

## Objectives & Skills Covered

* **User & Permission Management:** Created non-root users, configured `sudo` privileges, managed group ownership (`chown`), and enforced directory permissions (`chmod`, `SGID`).
* **Process & Resource Monitoring:** Monitored disk usage, memory, and active processes using `df`, `free`, `lsblk`, `ncdu`, `htop`, and `systemctl`.
* **Security & Firewall:** Configured `UFW` (Uncomplicated Firewall) to restrict incoming traffic strictly to `OpenSSH` and `Nginx HTTP`, and set up SSH key-based authentication (`ssh-keygen`).
* **Web Server (Nginx):** Deployed an Nginx web server, customized static HTML content under `/var/www/html`, and verified local HTTP responses via `curl`.
* **Database Administration (MySQL):** Installed MySQL, created relational tables, configured a dedicated least-privilege application user (`GRANT` on a single database), and resolved `PROCESS` privilege errors during backups using `mysqldump --no-tablespaces`.
* **Bash Scripting & Automation:** Wrote shell scripts for system health logging and automated full-directory backups (`tar -czvf`) scheduled via `cron`.

## Repository Structure

```text
ubuntu-server-homelab/
├── README.md
├── scripts/
│   ├── hello.sh             # System date & status logging script
│   └── backup_site.sh       # Compresses /var/www/html into a .tar.gz archive
└── nginx/
    └── index.html           # Custom static web page hosted on Nginx
```

## Key Troubleshooting Takeaways

* **MySQL Dump Permissions:** Running `mysqldump` with a restricted non-root user triggered an `Access denied; you need the PROCESS privilege` error. Resolved securely without granting global privileges by appending the `--no-tablespaces` flag.
* **Web Server Caching:** Verified live HTML updates directly from the server CLI using `curl http://localhost` to isolate browser cache behavior.
