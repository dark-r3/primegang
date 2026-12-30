#!/data/data/com.termux/files/usr/bin/bash
clear
R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'
B='\033[1;34m'; M='\033[1;35m'; C='\033[1;36m'; N='\033[0m'
W=$(tput cols 2>/dev/null || echo 40)

h=$((10#$(date +%H)))
wish="Good Evening"
(( h < 17 )) && wish="Good Afternoon"
(( h < 12 )) && wish="Good Morning"

termux-tts-speak "Welcome to Prime Gang" >/dev/null 2>&1 &

echo -e "${C}╔$(printf '═%.0s' $(seq 1 $((W-2))))╗${N}"
art=$(paste -d' ' <(figlet -f big PRIME) <(figlet -f big GANG))
if command -v lolcat >/dev/null; then echo "$art" | lolcat
else echo -e "$Y$art$N"; fi
echo -e "${C}╚$(printf '═%.0s' $(seq 1 $((W-2))))╝${N}"

msg=">> $wish, WELCOME TO PRIME GANG <<"
echo -ne "$G"
for ((i=0; i<${#msg}; i++)); do echo -n "${msg:$i:1}"; sleep 0.03; done
echo -e "$N\n"

bat=$(timeout 3 termux-battery-status 2>/dev/null | jq -r '"\(.percentage)% (\(.status))"' 2>/dev/null)
ram=$(free -m 2>/dev/null | awk '/Mem:/ {printf "%s / %s MB", $3, $2}')
ip=$(curl -s --max-time 3 https://ifconfig.me 2>/dev/null)
up=$(uptime -p 2>/dev/null | sed 's/up //')

echo -e "${M}┌─────────── SYSTEM INFO ───────────┐${N}"
echo -e "${Y}  Date    ${N}: $(date '+%d-%m-%Y  %I:%M %p')"
echo -e "${G}  Battery ${N}: ${bat:-N/A}"
echo -e "${C}  RAM     ${N}: ${ram:-N/A}"
echo -e "${B}  Storage ${N}: $(df -h $HOME | awk 'NR==2{print $3 " / " $2}')"
echo -e "${R}  IP      ${N}: ${ip:-Offline}"
echo -e "${M}  Uptime  ${N}: ${up:-N/A}"
echo -e "${M}└───────────────────────────────────┘${N}"
echo

PS1='\[\033[1;31m\]┌─[\[\033[1;33m\]PRIME GANG\[\033[1;31m\]]─[\[\033[1;36m\]\w\[\033[1;31m\]]\n└──╼ \[\033[1;32m\]$ \[\033[0m\]'
