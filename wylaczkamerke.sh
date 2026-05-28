# autor: chatgpt
#!/bin/bash

echo "[*] Dodawanie kamerki do blacklisty..."

# Dodanie modułu kamerki do blacklisty
echo "blacklist uvcvideo" | sudo tee /etc/modprobe.d/blacklist-webcam.conf

# Wyłączenie aktualnie załadowanego modułu
sudo modprobe -r uvcvideo

echo "[+] Kamerka wyłączona i dodana do blacklisty."
echo "[!] Restart zalecany, bo Linux czasem trzyma się sterowników jak pijany płotu."
