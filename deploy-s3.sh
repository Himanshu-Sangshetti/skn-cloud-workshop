#!/bin/bash

# AWS S3 Deployment Script for CloudHost Workshop
# This script automates the deployment of your static website to AWS S3

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   AWS S3 Deployment Script${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo -e "${RED}Error: AWS CLI is not installed.${NC}"
    echo "Please install it from: https://aws.amazon.com/cli/"
    exit 1
fi

# Check if user is logged in to AWS
if ! aws sts get-caller-identity &> /dev/null; then
    echo -e "${RED}Error: AWS credentials not configured.${NC}"
    echo "Please run: aws configure"
    exit 1
fi

echo -e "${GREEN}✓ AWS CLI is installed and configured${NC}"
echo ""

# Get bucket name from user
read -p "Enter your S3 bucket name (must be unique): " BUCKET_NAME

if [ -z "$BUCKET_NAME" ]; then
    echo -e "${RED}Error: Bucket name cannot be empty${NC}"
    exit 1
fi

# Get AWS region
read -p "Enter AWS region (default: us-east-1): " AWS_REGION
AWS_REGION=${AWS_REGION:-us-east-1}

echo ""
echo -e "${YELLOW}Creating S3 bucket: $BUCKET_NAME in region: $AWS_REGION${NC}"

# Create S3 bucket
if aws s3 mb s3://$BUCKET_NAME --region $AWS_REGION; then
    echo -e "${GREEN}✓ Bucket created successfully${NC}"
else
    echo -e "${YELLOW}Note: Bucket might already exist or name is taken${NC}"
fi

echo ""
echo -e "${YELLOW}Uploading files to S3...${NC}"

# Upload files to S3
aws s3 cp index.html s3://$BUCKET_NAME/ --content-type "text/html"
aws s3 cp styles.css s3://$BUCKET_NAME/ --content-type "text/css"
aws s3 cp script.js s3://$BUCKET_NAME/ --content-type "application/javascript"

echo -e "${GREEN}✓ Files uploaded successfully${NC}"
echo ""

echo -e "${YELLOW}Enabling static website hosting...${NC}"

# Enable static website hosting
aws s3 website s3://$BUCKET_NAME/ --index-document index.html --error-document index.html

echo -e "${GREEN}✓ Static website hosting enabled${NC}"
echo ""

echo -e "${YELLOW}Setting bucket policy for public access...${NC}"

# Create bucket policy
POLICY='{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::'$BUCKET_NAME'/*"
    }
  ]
}'

# Apply bucket policy
echo "$POLICY" | aws s3api put-bucket-policy --bucket $BUCKET_NAME --policy file:///dev/stdin

# Disable block public access
aws s3api put-public-access-block \
    --bucket $BUCKET_NAME \
    --public-access-block-configuration "BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false"

echo -e "${GREEN}✓ Bucket policy configured${NC}"
echo ""

# Get website URL
WEBSITE_URL="http://$BUCKET_NAME.s3-website-$AWS_REGION.amazonaws.com"

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   Deployment Complete! 🎉${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "Your website is now live at:"
echo -e "${GREEN}$WEBSITE_URL${NC}"
echo ""
echo -e "It may take a few moments to become available."
echo ""
echo -e "${YELLOW}Next Steps:${NC}"
echo "1. Visit the URL above to see your website"
echo "2. (Optional) Set up CloudFront for HTTPS and better performance"
echo "3. (Optional) Configure a custom domain with Route53"
echo ""
echo -e "${YELLOW}To update your website, run:${NC}"
echo "  aws s3 sync . s3://$BUCKET_NAME --exclude \".git/*\" --exclude \"*.sh\""
echo ""

