#!/bin/bash

# Setup script for secure web server
echo "Setting up secure web server..."

# Update package list
echo "Updating package list..."
sudo apt update

# Install Nginx
echo "Installing Nginx..."
sudo apt install nginx -y

# Copy HTML file to web root
echo "Copying HTML file to web root..."
sudo cp index.html /var/www/html/

# Create SSL certificate directory
echo "Creating SSL certificate directory..."
sudo mkdir -p /etc/nginx/ssl

# Generate self-signed SSL certificate
echo "Generating self-signed SSL certificate..."
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/ssl/nginx.key -out /etc/nginx/ssl/nginx.crt -subj "/C=US/ST=Denial/L=Springfield/O=Dis/CN=localhost"

# Copy Nginx configuration
echo "Copying Nginx configuration..."
sudo cp nginx-config/secure-server /etc/nginx/sites-available/

# Enable the site
echo "Enabling the site..."
sudo ln -s /etc/nginx/sites-available/secure-server /etc/nginx/sites-enabled/

# Remove the default site
echo "Removing default site..."
sudo rm /etc/nginx/sites-enabled/default

# Test the configuration
echo "Testing Nginx configuration..."
sudo nginx -t

# Restart Nginx
echo "Restarting Nginx..."
sudo systemctl restart nginx

echo "Setup complete!"
echo "Access your secure server at https://localhost"
echo "Note: You'll see a security warning because the certificate is self-signed."

echo ""
echo "Setting up multiple local sites..."
echo "Creating project directories..."
sudo mkdir -p /var/www/mysecurewebserver
sudo mkdir -p /var/www/api
sudo chown -R \$USER:\$USER /var/www/mysecurewebserver /var/www/api

echo "Creating sample index files..."
echo "<h1>Welcome to My Secure Web Server</h1>" > /var/www/mysecurewebserver/index.html
echo "<h1>Welcome to My Local API Server</h1>" > /var/www/api/index.html

echo "Generating SSL certificate for multiple sites..."
sudo mkdir -p /etc/ssl/mysecurewebserver
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/ssl/mysecurewebserver/mysecureweb.local.key -out /etc/ssl/mysecurewebserver/mysecureweb.local.crt -subj "/C=US/ST=Denial/L=Springfield/O=Dis/CN=mysecureweb.local"

echo "Creating Nginx configuration for multiple sites..."
sudo cp multiple-sites/mysecurewebserver.conf /etc/nginx/sites-available/mysecurewebserver
sudo cp multiple-sites/api.conf /etc/nginx/sites-available/api

echo "Enabling multiple sites..."
sudo ln -sf /etc/nginx/sites-available/mysecurewebserver /etc/nginx/sites-enabled/
sudo ln -sf /etc/nginx/sites-available/api /etc/nginx/sites-enabled/

echo "Updating hosts file..."
echo "127.0.0.1   mysecureweb.local" | sudo tee -a /etc/hosts
echo "127.0.0.1   api.local" | sudo tee -a /etc/hosts

echo "Testing Nginx configuration..."
sudo nginx -t

echo "Restarting Nginx..."
sudo systemctl reload nginx

echo ""
echo "Multiple sites setup complete!"
echo "Access your sites at:"
echo "  - https://mysecureweb.local"
echo "  - https://api.local"
echo "Note: You'll see security warnings because these use self-signed certificates."
