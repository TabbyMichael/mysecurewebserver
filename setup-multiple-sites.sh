#!/bin/bash

# Setup script for multiple local sites
echo "Setting up multiple local sites..."

# Create project directories
echo "Creating project directories..."
sudo mkdir -p /var/www/mysecurewebserver
sudo mkdir -p /var/www/api
sudo chown -R $USER:$USER /var/www/mysecurewebserver /var/www/api

# Copy sample index files
echo "Copying sample index files..."
sudo cp multiple-sites/mysecurewebserver/index.html /var/www/mysecurewebserver/
sudo cp multiple-sites/api/index.html /var/www/api/

# Generate SSL certificate for multiple sites
echo "Generating SSL certificate for multiple sites..."
sudo mkdir -p /etc/ssl/mysecurewebserver
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/ssl/mysecurewebserver/mysecureweb.local.key -out /etc/ssl/mysecurewebserver/mysecureweb.local.crt -subj "/C=US/ST=Denial/L=Springfield/O=Dis/CN=mysecureweb.local"

# Copy Nginx configuration for multiple sites
echo "Copying Nginx configuration for multiple sites..."
sudo cp multiple-sites/mysecurewebserver.conf /etc/nginx/sites-available/mysecurewebserver
sudo cp multiple-sites/api.conf /etc/nginx/sites-available/api

# Enable multiple sites
echo "Enabling multiple sites..."
sudo ln -sf /etc/nginx/sites-available/mysecurewebserver /etc/nginx/sites-enabled/
sudo ln -sf /etc/nginx/sites-available/api /etc/nginx/sites-enabled/

# Update hosts file
echo "Updating hosts file..."
echo "127.0.0.1   mysecureweb.local" | sudo tee -a /etc/hosts
echo "127.0.0.1   api.local" | sudo tee -a /etc/hosts

# Test Nginx configuration
echo "Testing Nginx configuration..."
sudo nginx -t

# Restart Nginx
echo "Restarting Nginx..."
sudo systemctl reload nginx

echo ""
echo "Multiple sites setup complete!"
echo "Access your sites at:"
echo "  - https://mysecureweb.local"
echo "  - https://api.local"
echo "Note: You'll see security warnings because these use self-signed certificates."