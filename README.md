# Linux System Health Monitor

A Bash-based system health monitoring script designed for Linux environments.  
This script provides quick visibility into essential system information and alerts for disk usage and service status.

--------------------------------------*********************************--------------------------------

# Features

Displays system hostname
Detects operating system version
Shows system uptime
Monitors disk usage for critical partitions
Alerts if usage exceeds **85%**
Shows **OK** status if usage is normal
Allows user to **dynamically check the status of any systemd service**
Logs output to a file in the user's home directory

---------------------------------------------*****************************-------------------------------

# Requirements

- Linux OS (Tested on Ubuntu)
- Bash shell
- `systemd` (for service status checks)
- Basic Linux utilities (`df`, `awk`, `hostname`, `uptime`)

------------------------------------------*********************************-------------------------------

# Script Output

The script writes system health information to your specified path. you can change the path of your own choice


---

                                     How to Use

# Make the script executable

chmod +x linux_system_health_monitor.sh

# Running the script

./linux_system_health_monitor.sh

