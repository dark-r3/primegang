#!/data/data/com.termux/files/usr/bin/bash
echo "Installing Prime Gang banner..."
pkg update -y
pkg install -y figlet termux-api ruby jq curl
gem install lolcat
curl -fsSL https://raw.githubusercontent.com/dark-r3/primegang/main/primegang.sh -o ~/.primegang.sh
sed -i '/primegang/d' ~/.bashrc
echo 'source ~/.primegang.sh' >> ~/.bashrc
touch ~/.hushlogin
echo "Done! Restart Termux."
