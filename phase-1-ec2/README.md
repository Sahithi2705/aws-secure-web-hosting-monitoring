# Phase 1 – Deploy a Web Server Using Amazon EC2

## Objective

Launch an Amazon EC2 instance, install the Apache HTTP Server, and host a basic webpage accessible through the internet.

## AWS Configuration

| Configuration | Value |
|---|---|
| AWS Region | Asia Pacific (Mumbai) |
| Operating System | Amazon Linux 2023 |
| Instance Type | t3.micro |
| Instance Name | pixelframe-web-server |
| Web Server | Apache HTTP Server |
| HTTP Port | 80 |
| SSH Port | 22 |

## Implementation Steps

### 1. Launch EC2 Instance

- Selected Amazon Linux 2023 AMI.
- Configured the instance type as t3.micro.
- Created a key pair for secure access.
- Configured a security group.

### 2. Configure Security Group

| Protocol | Port | Source | Purpose |
|---|---:|---|---|
| SSH | 22 | My IP | Remote administration |
| HTTP | 80 | 0.0.0.0/0 | Public website access |

### 3. Install Apache

Connected to the EC2 instance using EC2 Instance Connect.

Executed:

```bash
sudo dnf update -y
sudo dnf install httpd -y
```

### 4. Start Apache

```bash
sudo systemctl enable --now httpd
sudo systemctl status httpd
```

Verified that Apache was active and running.

### 5. Deploy the Webpage

Created a custom webpage in Apache's document root:

```bash
sudo tee /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>PixelFrame Pvt Ltd</title>
</head>
<body>
    <h1>Welcome to PixelFrame Pvt Ltd!</h1>
    <h2>Secure Web Hosting Platform</h2>
    <p>My first website hosted on Amazon EC2.</p>
    <p>Powered by Amazon Linux 2023 and Apache.</p>
</body>
</html>
EOF
```

### 6. Verify Deployment

Accessed the EC2 public IPv4 address through a web browser using HTTP.

Successfully displayed the PixelFrame webpage.

## Screenshots

The screenshots folder contains:

- EC2 instance running.
- Apache service status.
- Live website.
- Security group inbound rules.

## Outcome

Successfully deployed and accessed a custom webpage using Amazon EC2 and Apache HTTP Server.

## Concepts Learned

- EC2 instance provisioning.
- Amazon Machine Images (AMIs).
- Security groups and inbound rules.
- SSH-based instance access.
- Linux package management using DNF.
- Apache web server installation and management.
- Hosting a webpage on a public cloud instance.