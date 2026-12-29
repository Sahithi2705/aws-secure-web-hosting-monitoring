#!/bin/bash

# Update system packages
sudo dnf update -y

# Install Apache
sudo dnf install httpd -y

# Enable and start Apache
sudo systemctl enable --now httpd

# Check Apache status
sudo systemctl status httpd

# Create website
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