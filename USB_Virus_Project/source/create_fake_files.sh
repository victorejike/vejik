#!/bin/bash
# Creates tempting fake files on USB

USB_PATH="$1"

echo "Creating tempting fake files in $USB_PATH..."

# Create fake documents that are actually executables
cat > "$USB_PATH/Company_Salaries.xlsx.exe" << 'EOF'
#!/bin/bash
echo "This would be the virus" > /dev/null
EOF

cat > "$USB_PATH/Passwords.txt.exe" << 'EOF'
#!/bin/bash
echo "This would be the virus" > /dev/null
EOF

cat > "$USB_PATH/Vacation_Photos.jpg.exe" << 'EOF'
#!/bin/bash
echo "This would be the virus" > /dev/null
EOF

cat > "$USB_PATH/Setup_Installer.exe" << 'EOF'
#!/bin/bash
echo "This would be the virus" > /dev/null
EOF

# Make them executable
chmod +x "$USB_PATH"/*.exe 2>/dev/null

# Create a tempting folder
mkdir -p "$USB_PATH/Confidential_Docs"
cat > "$USB_PATH/Confidential_Docs/CEO_Passwords.txt" << 'EOF'
This is a fake file to lure users
The real virus is hidden elsewhere
EOF

echo "✅ Fake files created"