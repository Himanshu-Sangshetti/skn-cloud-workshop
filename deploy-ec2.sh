#!/bin/bash

# AWS EC2 Deployment Script for CloudHost Workshop
# This script helps you deploy your website to an existing EC2 instance

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   AWS EC2 Deployment Script${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

echo "This script will help you deploy your website to EC2."
echo "Make sure you have:"
echo "  1. An EC2 instance running"
echo "  2. Your .pem key file"
echo "  3. SSH access enabled (port 22)"
echo ""

# Get EC2 details from user
read -p "Enter your EC2 Public IP: " EC2_IP

if [ -z "$EC2_IP" ]; then
    echo -e "${RED}Error: IP address cannot be empty${NC}"
    exit 1
fi

read -p "Enter path to your .pem key file: " KEY_FILE

if [ ! -f "$KEY_FILE" ]; then
    echo -e "${RED}Error: Key file not found: $KEY_FILE${NC}"
    exit 1
fi

read -p "Enter EC2 username (default: ec2-user): " EC2_USER
EC2_USER=${EC2_USER:-ec2-user}

echo ""
echo -e "${YELLOW}Setting key file permissions...${NC}"
chmod 400 "$KEY_FILE"
echo -e "${GREEN}✓ Key file permissions set${NC}"

echo ""
echo -e "${YELLOW}Testing SSH connection...${NC}"

if ssh -i "$KEY_FILE" -o StrictHostKeyChecking=no -o ConnectTimeout=5 $EC2_USER@$EC2_IP "echo 'Connection successful'" &> /dev/null; then
    echo -e "${GREEN}✓ SSH connection successful${NC}"
else
    echo -e "${RED}Error: Cannot connect to EC2 instance${NC}"
    echo "Please check:"
    echo "  - Security group allows SSH (port 22) from your IP"
    echo "  - Instance is running"
    echo "  - IP address is correct"
    echo "  - Key file is correct"
    exit 1
fi

echo ""
echo -e "${YELLOW}Choose web server:${NC}"
echo "1) Nginx (Recommended)"
echo "2) Apache"
read -p "Enter choice [1-2]: " SERVER_CHOICE

if [ "$SERVER_CHOICE" == "1" ]; then
    WEB_ROOT="/usr/share/nginx/html"
    SERVICE_NAME="nginx"
    INSTALL_CMD="sudo dnf install nginx -y || sudo apt install nginx -y"
elif [ "$SERVER_CHOICE" == "2" ]; then
    WEB_ROOT="/var/www/html"
    SERVICE_NAME="httpd"
    INSTALL_CMD="sudo dnf install httpd -y || sudo apt install apache2 -y"
else
    echo -e "${RED}Invalid choice${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}Uploading files to EC2...${NC}"

# Upload files
scp -i "$KEY_FILE" -o StrictHostKeyChecking=no index.html $EC2_USER@$EC2_IP:~/ && \
scp -i "$KEY_FILE" -o StrictHostKeyChecking=no styles.css $EC2_USER@$EC2_IP:~/ && \
scp -i "$KEY_FILE" -o StrictHostKeyChecking=no script.js $EC2_USER@$EC2_IP:~/

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Files uploaded successfully${NC}"
else
    echo -e "${RED}Error uploading files${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}Setting up web server on EC2...${NC}"

# SSH and run commands on EC2
ssh -i "$KEY_FILE" -o StrictHostKeyChecking=no $EC2_USER@$EC2_IP << EOF
    echo "Installing web server..."
    $INSTALL_CMD
    
    echo "Starting web server..."
    sudo systemctl start $SERVICE_NAME
    sudo systemctl enable $SERVICE_NAME
    
    echo "Deploying website files..."
    sudo rm -rf $WEB_ROOT/*
    sudo mv ~/index.html ~/styles.css ~/script.js $WEB_ROOT/
    
    echo "Setting permissions..."
    sudo chmod -R 755 $WEB_ROOT
    
    echo "Restarting web server..."
    sudo systemctl restart $SERVICE_NAME
    
    echo "Checking web server status..."
    sudo systemctl is-active $SERVICE_NAME
EOF

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Deployment complete${NC}"
else
    echo -e "${RED}Error during deployment${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   Deployment Complete! 🎉${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "Your website should now be live at:"
echo -e "${GREEN}http://$EC2_IP${NC}"
echo ""
echo -e "${YELLOW}Important:${NC}"
echo "Make sure your security group allows HTTP (port 80) from 0.0.0.0/0"
echo ""
echo -e "${YELLOW}To SSH into your server:${NC}"
echo "  ssh -i $KEY_FILE $EC2_USER@$EC2_IP"
echo ""
echo -e "${YELLOW}To check web server logs:${NC}"
echo "  sudo tail -f /var/log/$SERVICE_NAME/error.log"
echo ""

