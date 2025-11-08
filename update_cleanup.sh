#!/bin/bash
# ------------------------------------------
# 🔄 System Update and Cleanup Script
# ------------------------------------------

echo "Updating system packages..."
sudo apt update -y && sudo apt upgrade -y

if [ $? -eq 0 ]; then
    echo "System packages updated successfully!"
else
    echo "Error during update."
fi

echo "Cleaning up unused packages..."
sudo apt autoremove -y && sudo apt clean

echo "Cleanup complete."
