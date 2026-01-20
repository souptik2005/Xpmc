#!/bin/bash
# ============================================================
# AWS CodeDeploy Agent Installation Script
# OS      : Ubuntu 22.04
# Purpose : Install, enable, and verify CodeDeploy agent
# ============================================================

set -e

echo "========== Updating system =========="
sudo apt update -y

echo "========== Installing dependencies =========="
sudo apt install -y ruby-full wget curl

echo "========== Moving to /tmp directory =========="
cd /tmp

echo "========== Downloading CodeDeploy installer =========="
if [ ! -f install ]; then
  wget https://aws-codedeploy-us-east-1.s3.us-east-1.amazonaws.com/latest/install
fi

echo "========== Granting execute permission =========="
chmod +x install

echo "========== Installing CodeDeploy agent =========="
sudo ./install auto

echo "========== Enabling CodeDeploy service =========="
sudo systemctl enable codedeploy-agent

echo "========== Starting CodeDeploy service =========="
sudo systemctl start codedeploy-agent

echo "========== Verifying CodeDeploy agent status =========="
sudo systemctl status codedeploy-agent --no-pager

echo "========== CodeDeploy Agent Installed Successfully =========="
