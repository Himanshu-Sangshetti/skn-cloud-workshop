# 🚀 CloudHost Workshop - AWS S3 & EC2 Deployment Demo

A modern, sleek single-page website demonstrating how to deploy static websites using **AWS S3** and **AWS EC2**. Perfect for workshops, tutorials, and learning cloud hosting fundamentals.

## 📋 Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Quick Start](#quick-start)
- [Deployment Guide](#deployment-guide)
  - [Method 1: AWS S3 Static Website Hosting](#method-1-aws-s3-static-website-hosting)
  - [Method 2: AWS EC2 Instance Deployment](#method-2-aws-ec2-instance-deployment)
- [Cost Comparison](#cost-comparison)
- [Troubleshooting](#troubleshooting)
- [Best Practices](#best-practices)

---

## ✨ Features

- **Modern UI/UX**: Built with Tailwind CSS for a sleek, professional look
- **Fully Responsive**: Works perfectly on desktop, tablet, and mobile devices
- **Interactive Components**: 
  - Cost calculator for S3 vs EC2 comparison
  - Animated counters and statistics
  - Smooth scroll navigation
  - Contact form with validation
- **Performance Optimized**: 
  - Fast loading times
  - Lazy loading for images
  - Optimized animations
- **Accessible**: Built with accessibility best practices
- **Easter Eggs**: Try the Konami Code! (↑ ↑ ↓ ↓ ← → ← → B A)

---

## 🛠️ Tech Stack

- **HTML5**: Semantic markup
- **CSS3**: Custom animations and transitions
- **Tailwind CSS**: Utility-first CSS framework (via CDN)
- **JavaScript (ES6+)**: Interactive functionality
- **Font Awesome**: Icon library
- **AOS Library**: Animate On Scroll effects

**No build tools or dependencies required!** Everything runs directly in the browser.

---

## 🚀 Quick Start

### Local Development

1. **Clone or download the repository**
   ```bash
   git clone <your-repo-url>
   cd cloudhost-workshop
   ```

2. **Open the website**
   
   Simply open `index.html` in your browser:
   ```bash
   # On macOS
   open index.html
   
   # On Windows
   start index.html
   
   # On Linux
   xdg-open index.html
   ```

3. **Or use a local server** (recommended)
   
   ```bash
   # Using Python 3
   python -m http.server 8000
   
   # Using Python 2
   python -m SimpleHTTPServer 8000
   
   # Using Node.js (if you have http-server installed)
   npx http-server -p 8000
   
   # Using PHP
   php -S localhost:8000
   ```
   
   Then open `http://localhost:8000` in your browser.

---

## 📦 Deployment Guide

### Method 1: AWS S3 Static Website Hosting

S3 is perfect for static websites - it's cost-effective, scalable, and requires no server management.

#### Prerequisites
- AWS Account
- AWS CLI installed (optional but recommended)
- Your website files (index.html, styles.css, script.js)

#### Step-by-Step Instructions

##### Option A: Using AWS Console (GUI)

1. **Create an S3 Bucket**
   
   - Go to [AWS S3 Console](https://s3.console.aws.amazon.com/)
   - Click **"Create bucket"**
   - Enter a unique bucket name (e.g., `my-workshop-site-2025`)
   - Choose your preferred AWS region
   - **Uncheck** "Block all public access" (we need public access for website hosting)
   - Acknowledge the warning about public access
   - Click **"Create bucket"**

2. **Upload Your Website Files**
   
   - Click on your newly created bucket
   - Click **"Upload"**
   - Add files: `index.html`, `styles.css`, `script.js`
   - Click **"Upload"**

3. **Enable Static Website Hosting**
   
   - In your bucket, go to the **"Properties"** tab
   - Scroll down to **"Static website hosting"**
   - Click **"Edit"**
   - Select **"Enable"**
   - Set Index document: `index.html`
   - Set Error document: `index.html` (optional)
   - Click **"Save changes"**
   - Note the **Bucket website endpoint** URL (e.g., `http://bucket-name.s3-website-region.amazonaws.com`)

4. **Set Bucket Policy for Public Access**
   
   - Go to the **"Permissions"** tab
   - Click **"Bucket Policy"**
   - Add the following policy (replace `YOUR-BUCKET-NAME` with your actual bucket name):
   
   ```json
   {
     "Version": "2012-10-17",
     "Statement": [
       {
         "Sid": "PublicReadGetObject",
         "Effect": "Allow",
         "Principal": "*",
         "Action": "s3:GetObject",
         "Resource": "arn:aws:s3:::YOUR-BUCKET-NAME/*"
       }
     ]
   }
   ```
   
   - Click **"Save changes"**

5. **Access Your Website**
   
   - Open the bucket website endpoint URL in your browser
   - Your website should now be live! 🎉

##### Option B: Using AWS CLI

```bash
# 1. Create a bucket
aws s3 mb s3://my-workshop-site-2025 --region us-east-1

# 2. Upload files
aws s3 cp index.html s3://my-workshop-site-2025/
aws s3 cp styles.css s3://my-workshop-site-2025/
aws s3 cp script.js s3://my-workshop-site-2025/

# Or upload entire directory
aws s3 sync . s3://my-workshop-site-2025/ --exclude ".git/*"

# 3. Enable static website hosting
aws s3 website s3://my-workshop-site-2025/ --index-document index.html

# 4. Make bucket public (use the policy from above)
aws s3api put-bucket-policy --bucket my-workshop-site-2025 --policy file://bucket-policy.json

# 5. Get the website URL
echo "http://my-workshop-site-2025.s3-website-us-east-1.amazonaws.com"
```

#### Optional: CloudFront CDN Setup

For better performance and HTTPS support:

1. Go to [CloudFront Console](https://console.aws.amazon.com/cloudfront/)
2. Click **"Create Distribution"**
3. Origin Domain: Select your S3 bucket
4. Enable **"Use website endpoint"**
5. Set Viewer Protocol Policy to **"Redirect HTTP to HTTPS"**
6. Click **"Create Distribution"**
7. Wait for deployment (10-15 minutes)
8. Access via CloudFront domain name

---

### Method 2: AWS EC2 Instance Deployment

EC2 gives you full control over the server environment, perfect for dynamic applications or when you need custom configurations.

#### Prerequisites
- AWS Account
- Basic knowledge of Linux commands
- SSH client installed

#### Step-by-Step Instructions

##### 1. Launch an EC2 Instance

1. **Go to EC2 Console**
   - Navigate to [AWS EC2 Console](https://console.aws.amazon.com/ec2/)
   - Click **"Launch Instance"**

2. **Configure Instance**
   
   - **Name**: `CloudHost-Workshop-Server`
   - **AMI**: Select **Amazon Linux 2023** or **Ubuntu 22.04 LTS** (Free tier eligible)
   - **Instance Type**: `t2.micro` (Free tier eligible - 1 vCPU, 1GB RAM)
   - **Key Pair**: 
     - Create new key pair or use existing
     - Name: `cloudhost-workshop-key`
     - Type: RSA
     - Format: `.pem` (for Mac/Linux) or `.ppk` (for PuTTY on Windows)
     - **Download and save** your key file securely!

3. **Network Settings**
   
   - Click **"Edit"** in Network settings
   - Auto-assign public IP: **Enable**
   - Create security group or select existing
   - Add rules:
     - **SSH** (Port 22) - Source: Your IP or `0.0.0.0/0` (for testing only)
     - **HTTP** (Port 80) - Source: `0.0.0.0/0` (Anywhere)
     - **HTTPS** (Port 443) - Source: `0.0.0.0/0` (Anywhere)

4. **Storage**
   - Keep default 8GB (Free tier eligible)

5. **Launch Instance**
   - Review and click **"Launch Instance"**
   - Wait for instance to be in "Running" state

##### 2. Connect to Your EC2 Instance

**For Mac/Linux:**

```bash
# Set permissions for your key file
chmod 400 cloudhost-workshop-key.pem

# Connect via SSH (replace with your instance's public IP)
ssh -i cloudhost-workshop-key.pem ec2-user@YOUR-EC2-PUBLIC-IP

# For Ubuntu, use:
ssh -i cloudhost-workshop-key.pem ubuntu@YOUR-EC2-PUBLIC-IP
```

**For Windows:**

Use PuTTY or Windows Terminal:
```powershell
ssh -i cloudhost-workshop-key.pem ec2-user@YOUR-EC2-PUBLIC-IP
```

##### 3. Install Web Server

Choose either **Nginx** (recommended) or **Apache**:

**Option A: Nginx (Recommended)**

```bash
# For Amazon Linux 2023
sudo dnf update -y
sudo dnf install nginx -y

# For Ubuntu
sudo apt update
sudo apt install nginx -y

# Start and enable Nginx
sudo systemctl start nginx
sudo systemctl enable nginx

# Check status
sudo systemctl status nginx
```

**Option B: Apache**

```bash
# For Amazon Linux 2023
sudo dnf update -y
sudo dnf install httpd -y

# For Ubuntu
sudo apt update
sudo apt install apache2 -y

# Start and enable Apache
sudo systemctl start httpd  # or apache2 for Ubuntu
sudo systemctl enable httpd  # or apache2 for Ubuntu
```

##### 4. Deploy Your Website

**For Nginx:**

```bash
# Navigate to web root
cd /usr/share/nginx/html

# Remove default files
sudo rm -rf *

# Download your files (Method 1: Using Git)
sudo yum install git -y  # or: sudo apt install git -y
sudo git clone <your-repo-url> .

# OR download files directly (Method 2: Using wget/curl)
sudo wget https://your-domain.com/index.html
sudo wget https://your-domain.com/styles.css
sudo wget https://your-domain.com/script.js

# OR upload from your local machine (Method 3: Using SCP)
# Run this from your LOCAL machine, not EC2:
# scp -i cloudhost-workshop-key.pem index.html ec2-user@YOUR-EC2-PUBLIC-IP:~
# scp -i cloudhost-workshop-key.pem styles.css ec2-user@YOUR-EC2-PUBLIC-IP:~
# scp -i cloudhost-workshop-key.pem script.js ec2-user@YOUR-EC2-PUBLIC-IP:~

# Then move files to web root (back on EC2):
# sudo mv ~/*.html ~/*.css ~/*.js /usr/share/nginx/html/

# Set proper permissions
sudo chmod -R 755 /usr/share/nginx/html
sudo chown -R nginx:nginx /usr/share/nginx/html

# Restart Nginx
sudo systemctl restart nginx
```

**For Apache:**

```bash
# Navigate to web root
cd /var/www/html

# Remove default files
sudo rm -rf *

# Deploy files (use one of the methods above)

# Set proper permissions
sudo chmod -R 755 /var/www/html
sudo chown -R apache:apache /var/www/html  # or www-data:www-data for Ubuntu

# Restart Apache
sudo systemctl restart httpd  # or apache2 for Ubuntu
```

##### 5. Access Your Website

1. Get your EC2 instance's public IP from the AWS Console
2. Open your browser and navigate to: `http://YOUR-EC2-PUBLIC-IP`
3. Your website should be live! 🎉

##### 6. Optional: Configure Domain Name

If you have a domain name:

1. **Get an Elastic IP** (to have a static IP):
   - EC2 Console → Elastic IPs → Allocate Elastic IP address
   - Associate with your instance

2. **Update DNS Records**:
   - In your domain registrar (GoDaddy, Namecheap, Route53, etc.)
   - Create an **A Record** pointing to your Elastic IP

3. **Configure SSL/HTTPS** (using Let's Encrypt):

```bash
# Install Certbot
sudo dnf install certbot python3-certbot-nginx -y  # for Nginx
# OR
sudo dnf install certbot python3-certbot-apache -y  # for Apache

# Get certificate (replace with your domain)
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
# OR for Apache:
sudo certbot --apache -d yourdomain.com -d www.yourdomain.com

# Auto-renewal is set up automatically!
```

---

## 💰 Cost Comparison

### AWS S3 Static Hosting

**Monthly Costs (Approximate):**
- Storage: $0.023/GB (first 50 TB)
- Requests: $0.005 per 10,000 GET requests
- Data Transfer: $0.09/GB (first 10 TB)

**Example for 10,000 visitors/month:**
- Storage (1GB): ~$0.02
- Requests: ~$0.01
- Data Transfer (20GB): ~$1.80
- **Total: ~$2-5/month**

**Pros:**
- ✅ Very cost-effective
- ✅ Automatic scaling
- ✅ No server management
- ✅ High availability (99.99%)
- ✅ Pay only for what you use

**Cons:**
- ❌ Static content only
- ❌ No server-side processing

### AWS EC2 Instance

**Monthly Costs (Approximate):**
- t2.micro: ~$8.50/month (750 hours free in first 12 months)
- Data Transfer: Same as S3 (~$0.09/GB)
- Storage (EBS): $0.10/GB-month

**Example for same traffic:**
- Instance: $8.50
- Data Transfer: ~$1.80
- Storage (8GB): ~$0.80
- **Total: ~$11-15/month**

**Pros:**
- ✅ Full server control
- ✅ Run any application
- ✅ Custom configurations
- ✅ Server-side processing
- ✅ Multiple websites possible

**Cons:**
- ❌ More expensive
- ❌ Requires management
- ❌ Need to handle scaling
- ❌ Security maintenance

### When to Use Which?

| Use Case | Recommended |
|----------|-------------|
| Simple static website | **S3** |
| HTML/CSS/JS only | **S3** |
| Need backend/API | **EC2** |
| Need database | **EC2** |
| WordPress/PHP | **EC2** |
| Very high traffic | **S3 + CloudFront** |
| Custom software | **EC2** |
| Minimum cost | **S3** |

---

## 🔧 Troubleshooting

### S3 Issues

**Problem: 403 Forbidden Error**
- ✅ Check bucket policy is correct
- ✅ Verify "Block Public Access" is disabled
- ✅ Ensure files are uploaded correctly
- ✅ Check object permissions (should be public-read)

**Problem: 404 Not Found**
- ✅ Verify index.html is in root of bucket
- ✅ Check file names are correct (case-sensitive)
- ✅ Ensure static website hosting is enabled

**Problem: Website not updating**
- ✅ Clear browser cache (Ctrl+Shift+R / Cmd+Shift+R)
- ✅ CloudFront: Create invalidation if using CDN
- ✅ Check if correct files are uploaded

### EC2 Issues

**Problem: Cannot connect via SSH**
- ✅ Check security group allows SSH (port 22)
- ✅ Verify key file permissions: `chmod 400 key.pem`
- ✅ Use correct username (ec2-user, ubuntu, etc.)
- ✅ Instance is in "running" state

**Problem: Cannot access website**
- ✅ Check security group allows HTTP (port 80)
- ✅ Verify web server is running: `sudo systemctl status nginx`
- ✅ Check if files are in correct directory
- ✅ Look at web server logs: `sudo tail -f /var/log/nginx/error.log`

**Problem: Changes not showing**
- ✅ Clear browser cache
- ✅ Restart web server: `sudo systemctl restart nginx`
- ✅ Check file permissions: `ls -la /usr/share/nginx/html/`

**Problem: High costs**
- ✅ Stop instance when not in use
- ✅ Use t2.micro (free tier)
- ✅ Monitor data transfer usage
- ✅ Consider S3 for static content

---

## 🎯 Best Practices

### Security

1. **S3:**
   - Use bucket policies, not ACLs
   - Enable versioning for important files
   - Use CloudFront for HTTPS
   - Enable logging for auditing

2. **EC2:**
   - Keep software updated: `sudo dnf update -y`
   - Use security groups (firewall)
   - Disable password authentication (SSH keys only)
   - Enable CloudWatch monitoring
   - Regular backups (AMI snapshots)

### Performance

1. **S3:**
   - Enable CloudFront CDN
   - Compress files (gzip)
   - Optimize images
   - Use browser caching

2. **EC2:**
   - Enable gzip compression in Nginx/Apache
   - Use CDN for static assets
   - Monitor with CloudWatch
   - Consider auto-scaling for high traffic

### Cost Optimization

1. **S3:**
   - Use S3 Intelligent-Tiering for storage
   - Enable CloudFront to reduce S3 requests
   - Delete old files/versions

2. **EC2:**
   - Use Reserved Instances for production
   - Stop instances when not needed
   - Use Auto Scaling
   - Right-size your instance type

---

## 📚 Additional Resources

### AWS Documentation
- [S3 Static Website Hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
- [EC2 Getting Started](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EC2_GetStarted.html)
- [AWS Free Tier](https://aws.amazon.com/free/)

### Tutorials
- [AWS S3 Pricing Calculator](https://calculator.aws/#/)
- [Nginx Documentation](https://nginx.org/en/docs/)
- [Let's Encrypt](https://letsencrypt.org/)

### Tools
- [AWS CLI](https://aws.amazon.com/cli/)
- [Cyberduck](https://cyberduck.io/) - S3 file browser
- [WinSCP](https://winscp.net/) - File transfer for EC2

---

## 📝 File Structure

```
cloudhost-workshop/
├── index.html          # Main HTML file
├── styles.css          # Custom CSS styles
├── script.js           # JavaScript functionality
└── README.md          # This file!
```

---

## 🤝 Contributing

This is a workshop demo project. Feel free to:
- Fork and customize for your own workshops
- Submit issues or suggestions
- Share improvements

---

## 📄 License

This project is open source and available for educational purposes.

---

## 🎓 Workshop Tips

### For Instructors:
1. Start with local development
2. Show S3 deployment first (easier)
3. Then demonstrate EC2 (more control)
4. Discuss cost implications
5. Cover security basics
6. Show monitoring/logging

### For Students:
1. Try both methods
2. Understand the tradeoffs
3. Use free tier wisely
4. Clean up resources after testing
5. Don't commit AWS credentials to Git
6. Document your learnings

---

## 🚀 Quick Commands Cheat Sheet

### S3 Deployment
```bash
# Create bucket
aws s3 mb s3://my-bucket-name

# Upload files
aws s3 sync . s3://my-bucket-name --exclude ".git/*"

# Enable website hosting
aws s3 website s3://my-bucket-name --index-document index.html
```

### EC2 Deployment
```bash
# Connect
ssh -i key.pem ec2-user@IP

# Install Nginx
sudo dnf install nginx -y

# Deploy files
cd /usr/share/nginx/html
sudo wget YOUR-FILES

# Restart
sudo systemctl restart nginx
```

---

## 💡 Pro Tips

1. **Always use HTTPS in production** (use CloudFront for S3, Let's Encrypt for EC2)
2. **Set up monitoring** (CloudWatch for both methods)
3. **Enable logging** (S3 access logs, Nginx logs)
4. **Use version control** (Git) for your code
5. **Test in dev first** before deploying to production
6. **Document your changes** for future reference
7. **Set up billing alerts** to avoid surprise charges

---

## 🎉 Success!

Congratulations! You now know how to deploy websites using both AWS S3 and EC2. This knowledge is fundamental for any web developer or DevOps engineer.

**What's Next?**
- Try deploying with Route53 custom domains
- Implement CI/CD with GitHub Actions
- Add CloudWatch monitoring
- Try auto-scaling with EC2
- Explore serverless with Lambda

---

**Questions or Issues?** Open an issue or reach out during the workshop!

**Happy Hosting! ☁️🚀**

