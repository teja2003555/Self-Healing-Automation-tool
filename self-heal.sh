#!/bin/bash 
#============================================================
#Linux Self-Healing Automation Script
#Author : Teja
#============================================================

#=============== CONFIGURATION ==============================
LOGFILE="/var/log/selfheal.log"
SERVICEs=("sshd" "nginx")
MAX_CPU=80
DISK_LIMIT=85

#=============== LOGGIND FUNCTION ===========================

log() {
	echo "$(date '+%F %T') : $1" >> $LOGFILE
}

#=========== CHECK SERVICE STATUS ============================
for SERVICE in "${SERVICES[@]}"; do
	if ! systemctl is-active --quite $SERVICE; then
		log "$SERVICE is down. Restarting..."
		systemctl restart $SERVICE
		if systemctl is-active --quite $SERVICE; then
			log "$SERVICE" restarted successfully
		else
			log "Failed to restart $SERVICE. Please check manually!"
		fi
	fi
done

#============== CHECK DISK USAGE =============================
DISK_USAGE=df / | awk 'NR==2{print $5}' | tr -d '%'
if [ "$DISK_USE" -gt "$DISK_LIMIT" ]; then
	log "Disk usage is $DISK_USE%. Cleaning /var/log/*.log..."
	find /var/log -type f -name "*.log" -delete
	log "Log Cleanup done. New Usage: $(df / | awk 'NR==2{print $5}')"
fi

#============= CPU USAGE CHECK ===============================
TOP_PROC=$(ps -eo pid,pcpu --sort=-pcpu | awk 'NR==2{print $1, $2}')
PID=$(echo $TOP_PROC | awk '{print $1}')
CPU=$(echo $TOP_PROC | awk '{print int($2)}')

if [ "$CPU" -gt "$MAX_CPU" ]; then
	log "Killing process $PID using $CPU% CPU"
	kill -9 $PID
	log "Process $PID killed successfully."
fi

#==============================================================

