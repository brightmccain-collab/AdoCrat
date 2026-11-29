#!/bin/bash
# Security Setup Script for Adobe Acrobat Login Page
# Run this on your VPS to implement security measures

echo "Setting up security measures for Adobe Acrobat login page..."

# Step 1: Backup current nginx configuration
echo "Backing up current nginx configuration..."
sudo cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.backup

# Step 2: Copy security configuration
echo "Applying security configuration..."
sudo cp nginx-security.conf /etc/nginx/sites-available/default

# Step 3: Test nginx configuration
echo "Testing nginx configuration..."
sudo nginx -t

if [ $? -eq 0 ]; then
    echo "Nginx configuration test passed."
    
    # Step 4: Restart nginx
    echo "Restarting nginx..."
    sudo systemctl restart nginx
    
    echo "✅ Security measures implemented successfully!"
    echo "📋 Summary of security features:"
    echo "   - Rate limiting (5 req/s, 3 req/m for login)"
    echo "   - Bad user agent blocking"
    echo "   - Security headers"
    echo "   - Hidden file protection"
    echo "   - Path blocking for common scanners"
    echo "   - Honeypot field (in HTML)"
    echo "   - JavaScript bot detection (in HTML)"
else
    echo "❌ Nginx configuration test failed. Restoring backup..."
    sudo cp /etc/nginx/sites-available/default.backup /etc/nginx/sites-available/default
    echo "Backup restored. Please check the configuration."
fi
