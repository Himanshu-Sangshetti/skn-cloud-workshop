# ⚡ Quick Start Guide

Get your workshop site up and running in minutes!

## 🚀 Test Locally (30 seconds)

### Option 1: Direct File Open
```bash
# Just double-click index.html or:
open index.html  # macOS
start index.html # Windows
xdg-open index.html # Linux
```

### Option 2: Local Server (Recommended)
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000

# Node.js
npx http-server -p 8000

# PHP
php -S localhost:8000
```

Then open: `http://localhost:8000`

---

## ☁️ Deploy to AWS S3 (5 minutes)

### Prerequisites
- AWS Account (Free tier eligible)
- AWS CLI installed

### Quick Deploy

**Using the deployment script:**
```bash
# Make script executable (Mac/Linux)
chmod +x deploy-s3.sh

# Run the script
./deploy-s3.sh
```

**Manual deployment:**
```bash
# 1. Create bucket
aws s3 mb s3://my-unique-bucket-name

# 2. Upload files
aws s3 cp index.html s3://my-unique-bucket-name/
aws s3 cp styles.css s3://my-unique-bucket-name/
aws s3 cp script.js s3://my-unique-bucket-name/

# 3. Enable website hosting
aws s3 website s3://my-unique-bucket-name/ --index-document index.html

# 4. Make public (update bucket-policy.json first)
aws s3api put-bucket-policy --bucket my-unique-bucket-name --policy file://bucket-policy.json
```

**Your site URL:**
```
http://my-unique-bucket-name.s3-website-us-east-1.amazonaws.com
```

---

## 🖥️ Deploy to AWS EC2 (10 minutes)

### Prerequisites
- EC2 instance running (t2.micro recommended)
- .pem key file downloaded
- Security group allows HTTP (port 80) and SSH (port 22)

### Quick Deploy

**Using the deployment script:**
```bash
# Make script executable (Mac/Linux)
chmod +x deploy-ec2.sh

# Run the script
./deploy-ec2.sh
```

**Manual deployment:**

```bash
# 1. Set key permissions
chmod 400 your-key.pem

# 2. Upload files
scp -i your-key.pem index.html ec2-user@YOUR-IP:~/
scp -i your-key.pem styles.css ec2-user@YOUR-IP:~/
scp -i your-key.pem script.js ec2-user@YOUR-IP:~/

# 3. SSH into EC2
ssh -i your-key.pem ec2-user@YOUR-IP

# 4. Install and configure Nginx
sudo dnf install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx

# 5. Deploy files
sudo mv ~/*.html ~/*.css ~/*.js /usr/share/nginx/html/
sudo systemctl restart nginx
```

**Your site URL:**
```
http://YOUR-EC2-PUBLIC-IP
```

---

## 🎯 What to Do Next

1. **Visit your website** and test all features
2. **Try the interactive calculator** - adjust the sliders
3. **Test the contact form** submission
4. **Find the easter egg** - Try: ↑ ↑ ↓ ↓ ← → ← → B A
5. **Check mobile responsiveness**

---

## 🆘 Common Issues

### "403 Forbidden" on S3
```bash
# Make sure bucket policy is correct
aws s3api get-bucket-policy --bucket YOUR-BUCKET-NAME

# Update if needed
aws s3api put-bucket-policy --bucket YOUR-BUCKET-NAME --policy file://bucket-policy.json
```

### "Connection Refused" on EC2
```bash
# Check if Nginx is running
sudo systemctl status nginx

# Start if not running
sudo systemctl start nginx

# Check security group allows port 80
```

### "Permission Denied" SSH
```bash
# Fix key permissions
chmod 400 your-key.pem
```

---

## 💰 Estimated Costs

### S3 (Static Hosting)
- **Storage:** ~$0.02/month (1GB)
- **Traffic:** ~$2/month (10K visitors)
- **Total:** ~$2-5/month

### EC2 (Server)
- **Instance:** $8.50/month (t2.micro)
- **Traffic:** ~$2/month
- **Total:** ~$10-15/month

**Free Tier:**
- S3: 5GB storage, 20K GET requests (12 months)
- EC2: 750 hours/month t2.micro (12 months)

---

## 📚 Need More Help?

- **Full Documentation:** See `README.md`
- **AWS Documentation:** https://docs.aws.amazon.com
- **Troubleshooting:** Check the README's troubleshooting section

---

## 🎓 Learning Path

1. ✅ Deploy locally
2. ✅ Deploy to S3
3. ✅ Deploy to EC2
4. ⬜ Add custom domain
5. ⬜ Enable HTTPS
6. ⬜ Set up CloudFront CDN
7. ⬜ Configure auto-scaling

---

**Ready to deploy? Pick a method above and get started! 🚀**

For detailed explanations, see the full [README.md](README.md)

