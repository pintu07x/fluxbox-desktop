#!/bin/bash

echo "Installing Fluxbox Desktop í ½í²€"

apt update && apt upgrade
apt install fluxbox xterm tigervnc-standalone-server -y

mkdir -p ~/.vnc

cat > ~/.vnc/xstartup <<EOF
#!/bin/bash
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
startfluxbox &
EOF

chmod +x ~/.vnc/xstartup

echo "Setup Complete í ½íº€"
