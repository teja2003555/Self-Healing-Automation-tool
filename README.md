
# SELF-HEALING AUTOMATION TOOL

Developed a lightweight self-healing automation tool for Linux systems that detects and fixes common issues automatically.Implemented service monitoring, disk space cleanup, and CPU usage control using Bash scripting and systemd timers, reducing downtime and manual intervention.


## Features

* Servie moitoring
* Disk Usage Check
* CPU Usage control
* Logging & Alerts
* Automation



## Technologies used

* Linux RHEL version 9.4
* Bash scripting 
* Systemd (service + timer)
* Basic Linux Admin commands
## Flow

The script runs every minute via systemd timer --> Checks service status, disk usage, and CPU usage --> If an issue is found, it logs the event and performs corrective action(restart service, clean logs, kill process).
## Sample Log Output

- Date:time : nginx is down. Restarting...
- Date:time : Disk usage is 92%. Cleaning /var/log/*.log....
- Date:time : Killing process 1234 using 95% CPU.
## Installation

Install project files and place it in location given below

```
    selfheal.sh --> /usr/local/bin/selfheal.sh
```

```
    selfheal.timer --> /etc/systemd/system/selfheal.timer
```

```
    selfheal.service --> /etc/systemd/system/selfheal.service
```
