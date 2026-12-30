R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'
M='\033[1;35m'; C='\033[1;36m'; NC='\033[0m'

line() { echo -e "${C}--------------------------------${NC}"; }
need() { [[ -n "$1" ]] || { echo -e "${R}Usage: $2${NC}"; return 1; }; }

menu() {
    line; echo -e "${Y}   PRIME GANG COMMAND CENTER${NC}"; line
    local item
    for item in "update:System update" "info:Device info" "space:Storage" \
        "battery:Battery status" "myip:IP address" "weather:weather Mumbai" \
        "calc:calc '5*8'" "speak:speak hello" "vibe:Vibration" \
        "torch:torch on / off" "qr:qr 'text'" "short:short <url>" \
        "net:Ping test" "pass:pass 16" "note:note <text>" \
        "notes:Show notes" "timer:timer 60" "backup:backup <folder>" \
        "clean:Clean cache" "reload:Reload tools"; do
        printf "${G}%-8s${NC} %s\n" "${item%%:*}" "${item#*:}"
    done
    line
}

update() { pkg update -y && pkg upgrade -y; }
info() {
    echo "Model   : $(getprop ro.product.model)"
    echo "Android : $(getprop ro.build.version.release)"
    echo "Kernel  : $(uname -r)"
    echo "CPU     : $(getprop ro.product.cpu.abi)"
}
space()   { df -h "$HOME"; }
battery() { termux-battery-status | jq -r '"Charge: \(.percentage)%\nStatus: \(.status)\nTemp  : \(.temperature) C"'; }
myip()    { echo "Public IP: $(curl -s --max-time 10 https://ifconfig.me)"; }
weather() { curl -s --max-time 10 "https://wttr.in/${1:-Delhi}?0"; }
calc() {
    need "$*" "calc '5*8'" || return
    [[ "$*" =~ ^[0-9+*/().\ %^-]+$ ]] || { echo -e "${R}Sirf numbers aur + - * / ( )${NC}"; return 1; }
    awk "BEGIN { print $* }"
}
speak()  { termux-tts-speak "$*"; }
vibe()   { termux-vibrate -d "${1:-500}"; }
torch()  { termux-torch "${1:-on}"; }
qr()     { need "$*" "qr 'text'" && curl -s -F-=\<- qrenco.de <<< "$*"; }
short()  { need "$1" "short <url>" && curl -s --get --data-urlencode "url=$1" https://tinyurl.com/api-create.php; echo; }
net()    { command ping -c 4 "${1:-google.com}"; }
pass()   { LC_ALL=C tr -dc 'A-Za-z0-9@#%+=_' </dev/urandom | head -c "${1:-16}"; echo; }
note()   { need "$*" "note <text>" && echo "$(date '+%d-%m %H:%M') - $*" >> ~/.pg_notes && echo "Saved"; }
notes()  { cat ~/.pg_notes 2>/dev/null || echo "Koi note nahi"; }
timer() {
    [[ "$1" =~ ^[0-9]+$ ]] || { echo "Usage: timer 60"; return 1; }
    local i
    for (( i=$1; i>0; i-- )); do printf '\r%4ds ' "$i"; sleep 1; done
    echo -e "\r${G}Time up!${NC}"
    termux-vibrate -d 1000; termux-tts-speak "Time up"
}
backup() {
    need "$1" "backup <folder>" || return
    [[ -d "$1" ]] || { echo "Folder nahi mila"; return 1; }
    local f="$HOME/backup-$(date +%Y%m%d-%H%M%S).tar.gz"
    tar -czf "$f" "$1" && echo "Saved: $f"
}
clean()  { pkg clean && echo -e "${G}Cleaned${NC}"; }
reload() { source ~/.pgtools.sh; }
