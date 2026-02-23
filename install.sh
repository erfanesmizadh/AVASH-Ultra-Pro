#!/bin/bash
# =============================================
# AVASH_NET ENTERPRISE INFINITY
# Bash Server Control Panel – Ultimate Version
# Author: AVASH_NET
# =============================================

LIMIT=3000000
FILE_MAX=100000000
LOG_FILE="/var/log/avash_net_infinity.log"
TG_TOKEN=""      # توکن تلگرام برای هشدار (در صورت تمایل)
TG_CHAT_ID=""    # آیدی چت تلگرام

pause(){ read -p "Press Enter to continue..."; }

clear
echo -e "\e[1;32m============================================"
echo -e " AVASH_NET ENTERPRISE INFINITY"
echo -e " Ultimate Bash Server Control Panel"
echo -e "============================================\e[0m"
sleep 1

show_menu(){
    clear
    echo -e "\e[1;36m============================================"
    echo -e "          ULTRA ENTERPRISE DASHBOARD"
    echo -e "============================================\e[0m"
    echo "1) Apply ULTRA Limits (ulimit/file-max)"
    echo "2) Optimize Kernel & Network"
    echo "3) Enable BBRv2 + fq_pie"
    echo "4) Optimize Docker ulimits"
    echo "5) Apply Full Anti-DDoS Protection"
    echo "6) Show Visual Dashboard"
    echo "7) Start Monitoring & Alert System"
    echo "8) Apply All & Reboot"
    echo "0) Exit"
    echo "============================================"
    read -p "Choose an option: " choice
}

apply_limits(){
    echo "📌 Applying ULTRA Limits..."
    grep -q "AVASH_INFINITY_LIMIT" /etc/security/limits.conf || cat >> /etc/security/limits.conf <<EOL

# AVASH_INFINITY_LIMIT
* soft nofile $LIMIT
* hard nofile $LIMIT
root soft nofile $LIMIT
root hard nofile $LIMIT
EOL
    sed -i "s/^#DefaultLimitNOFILE=.*/DefaultLimitNOFILE=$LIMIT/" /etc/systemd/system.conf
    sed -i "s/^#DefaultLimitNOFILE=.*/DefaultLimitNOFILE=$LIMIT/" /etc/systemd/user.conf
    grep -q "DefaultLimitNOFILE=$LIMIT" /etc/systemd/system.conf || echo "DefaultLimitNOFILE=$LIMIT" >> /etc/systemd/system.conf
    grep -q "DefaultLimitNOFILE=$LIMIT" /etc/systemd/user.conf || echo "DefaultLimitNOFILE=$LIMIT" >> /etc/systemd/user.conf
    echo "✅ ULTRA Limits Applied"
    pause
}

optimize_kernel(){
    echo "📌 Optimizing Kernel & Network..."
    cat >> /etc/sysctl.conf <<EOL

# AVASH_INFINITY_NETWORK
fs.file-max = $FILE_MAX
net.core.somaxconn = 65535
net.core.netdev_max_backlog = 65535
net.core.rmem_max = 268435456
net.core.wmem_max = 268435456
net.core.rmem_default = 4194304
net.core.wmem_default = 4194304
net.ipv4.tcp_max_syn_backlog = 65535
net.ipv4.ip_local_port_range = 1024 65535
net.ipv4.tcp_fin_timeout = 8
net.ipv4.tcp_tw_reuse = 1
net.ipv4.tcp_mtu_probing = 1
net.ipv4.tcp_syncookies = 1
net.ipv4.tcp_max_tw_buckets = 10000000
net.ipv4.tcp_fastopen = 3
net.ipv4.tcp_keepalive_time = 300
net.ipv4.tcp_keepalive_intvl = 30
net.ipv4.tcp_keepalive_probes = 5
net.ipv4.tcp_slow_start_after_idle = 0
EOL
    sysctl -p
    echo "✅ Kernel & Network Optimized"
    pause
}

enable_bbrv2(){
    echo "📌 Enabling BBRv2 + fq_pie..."
    modprobe tcp_bbr 2>/dev/null
    echo "tcp_bbr" > /etc/modules-load.d/bbr.conf
    cat >> /etc/sysctl.conf <<EOL

# AVASH_INFINITY_BBR
net.core.default_qdisc=fq_pie
net.ipv4.tcp_congestion_control=bbr
EOL
    sysctl -p
    echo "✅ BBRv2 Enabled"
    pause
}

docker_optimize(){
    if command -v docker &> /dev/null; then
        echo "📌 Optimizing Docker ulimits..."
        mkdir -p /etc/docker
        cat > /etc/docker/daemon.json <<EOL
{
  "default-ulimits": {
    "nofile": {
      "Name": "nofile",
      "Hard": $LIMIT,
      "Soft": $LIMIT
    }
  }
}
EOL
        systemctl restart docker
        echo "✅ Docker Optimized"
    else
        echo "⚠️ Docker not installed"
    fi
    pause
}

antiddos_full(){
    echo "📌 Applying Full Anti-DDoS Protection..."
    cat >> /etc/security/limits.conf <<EOL

# AVASH_INFINITY_DDOS
* hard nproc 65535
* soft nproc 65535
root hard nproc 65535
root soft nproc 65535
EOL
    iptables -F
    iptables -A INPUT -p tcp --syn -m connlimit --connlimit-above 500 -j REJECT --reject-with tcp-reset
    iptables -A INPUT -p tcp --syn -m limit --limit 200/s --limit-burst 400 -j ACCEPT
    echo "✅ Full Anti-DDoS Protection Applied"
    pause
}

show_dashboard(){
    echo -e "\e[1;33m📊 Visual Dashboard\e[0m"
    echo "--------------------------------------------"
    echo "ULIMIT: $(ulimit -n)"
    echo "FILE-MAX: $(cat /proc/sys/fs/file-max)"
    echo "BBR: $(sysctl net.ipv4.tcp_congestion_control | awk '{print $3}')"
    echo "Docker Installed: $(command -v docker &> /dev/null && echo Yes || echo No)"
    echo "CPU Load: $(uptime | awk -F'load average:' '{print $2}')"
    echo "Memory Usage: $(free -h | awk '/Mem:/ {print $3 "/" $2}')"
    echo "Active TCP Connections: $(ss -s | grep TCP | awk '{print $2}')"
    echo "Network Interfaces:"
    ip -br addr show
    echo "--------------------------------------------"
    pause
}

monitor_alert(){
    echo "📌 Starting Monitoring & Alert System..."
    while true; do
        TCP_CONN=$(ss -s | grep TCP | awk '{print $2}')
        CPU_LOAD=$(uptime | awk -F'load average:' '{print $2}' | awk -F, '{print $1}' | xargs)
        if (( TCP_CONN > 5000 || $(echo "$CPU_LOAD > 5" | bc -l) )); then
            echo "$(date) ⚠️ High Load Detected: TCP=$TCP_CONN, Load=$CPU_LOAD" | tee -a $LOG_FILE
            if [[ -n "$TG_TOKEN" && -n "$TG_CHAT_ID" ]]; then
                curl -s -X POST "https://api.telegram.org/bot$TG_TOKEN/sendMessage" \
                -d chat_id=$TG_CHAT_ID -d text="⚠️ High Load: TCP=$TCP_CONN, Load=$CPU_LOAD"
            fi
        fi
        sleep 10
    done
}

apply_all_reboot(){
    apply_limits
    optimize_kernel
    enable_bbrv2
    docker_optimize
    antiddos_full
    systemctl daemon-reexec
    systemctl daemon-reload
    echo "✅ All settings applied. Rebooting in 5 seconds..."
    sleep 5
    reboot
}

while true; do
    show_menu
    case $choice in
        1) apply_limits ;;
        2) optimize_kernel ;;
        3) enable_bbrv2 ;;
        4) docker_optimize ;;
        5) antiddos_full ;;
        6) show_dashboard ;;
        7) monitor_alert ;;
        8) apply_all_reboot ;;
        0) exit ;;
        *) echo "Invalid option"; sleep 1 ;;
    esac
done
