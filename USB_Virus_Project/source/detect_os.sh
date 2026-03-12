#!/bin/bash
# Simple OS detector for USB

echo "=== USB Auto-Run Detector ==="

# Detect operating system
if [ -f "/mnt/windows/Windows/System32/cmd.exe" ] || [ -d "/run/media/$USER" ]; then
    echo "⚠️  Windows detected"
    # We'll handle this differently
elif [ -f "/System/Library/CoreServices/SystemVersion.plist" ]; then
    echo "🍎 macOS detected"
elif [ -d "/sdcard" ] || [ -d "/storage/emulated" ]; then
    echo "📱 Android detected"
elif [ -f "/etc/os-release" ]; then
    echo "🐧 Linux detected"
else
    echo "❓ Unknown OS"
fi