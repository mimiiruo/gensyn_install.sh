#!/bin/bash

# Gensyn Node One-Click Installation Script
# Make sure you have swarm.pem, userApiKey.json, and userData.json ready

set -e

echo "Starting Gensyn Node installation..."

# Step 1: Create 100GB Swap
echo "Step 1: Creating 100GB swap..."
rm -rf create-swap-100.sh && wget https://raw.githubusercontent.com/ezlabsnodes/autoinstall/main/create-swap-100.sh && chmod +x create-swap-100.sh && sudo ./create-swap-100.sh

# Step 2: Install Dependencies
echo "Step 2: Installing Node.js dependencies..."
rm -rf depedency-nodejs.sh && wget https://raw.githubusercontent.com/ezlabsnodes/autoinstall/main/depedency-nodejs.sh && chmod +x depedency-nodejs.sh && sudo ./depedency-nodejs.sh

# Step 3: Create ezlabs directory
echo "Step 3: Creating ezlabs directory..."
mkdir -p ezlabs

echo "IMPORTANT: Please copy the following files to /root/ezlabs/:"
echo "- swarm.pem"
echo "- userApiKey.json" 
echo "- userData.json"
echo ""
read -p "Press Enter after you've copied the required files to /root/ezlabs/..."

# Step 4: Install and run Gensyn node with systemd
echo "Step 4: Setting up Gensyn node with systemd..."
cd && rm -rf officialauto.zip systemd.sh && wget -O systemd.sh https://raw.githubusercontent.com/ezlabsnodes/gensyn/main/systemd.sh && chmod +x systemd.sh && ./systemd.sh

echo "Installation completed!"
echo ""
echo "Useful commands:"
echo "Check logs: journalctl -u rl-swarm -f -o cat"
echo "Check all logs: cat ~/rl-swarm/logs/swarm_launcher.log"
