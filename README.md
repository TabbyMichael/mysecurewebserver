# My Secure Web Server

This project sets up a local web server with SSL using Nginx.

## Prerequisites

- Ubuntu/Debian-based Linux system
- sudo privileges

## Setup Instructions

1. Install Nginx:
   ```bash
   sudo apt update
   sudo apt install nginx -y
   ```

2. Copy the HTML file to the web root:
   ```bash
   sudo cp index.html /var/www/html/
   ```

3. Create SSL certificate directory:
   ```bash
   sudo mkdir -p /etc/nginx/ssl
   ```

4. Generate a self-signed SSL certificate:
   ```bash
   sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/ssl/nginx.key -out /etc/nginx/ssl/nginx.crt -subj "/C=US/ST=Denial/L=Springfield/O=Dis/CN=localhost"
   ```

5. Copy the Nginx configuration:
   ```bash
   sudo cp nginx-config/secure-server /etc/nginx/sites-available/
   ```

6. Enable the site:
   ```bash
   sudo ln -s /etc/nginx/sites-available/secure-server /etc/nginx/sites-enabled/
   ```

7. Remove the default site:
   ```bash
   sudo rm /etc/nginx/sites-enabled/default
   ```

8. Test the configuration:
   ```bash
   sudo nginx -t
   ```

9. Restart Nginx:
   ```bash
   sudo systemctl restart nginx
   ```

10. Access your secure server at https://localhost

Note: You'll see a security warning because the certificate is self-signed. This is normal for local development.

## Multiple Local Sites Setup

This project also includes configuration for hosting multiple local sites:

1. `mysecureweb.local` - Frontend site
2. `api.local` - Backend API site

Both sites are configured to serve content over HTTPS with automatic HTTP to HTTPS redirection.

To access the multiple sites:
1. Run the setup script: `./setup.sh`
2. Visit:
   - https://mysecureweb.local
   - https://api.local

Note: You'll see security warnings for these sites as well because they use self-signed certificates.
# mysecurewebserver
