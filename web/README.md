# Nginx Web & Reverse Proxy

## Install & Recovery
1. Install Nginx: `sudo apt update && sudo apt install -y nginx`
2. Copy site configs to `/etc/nginx/sites-available/` and enable via symlink in `/etc/nginx/sites-enabled/`.
3. Reload service: `sudo systemctl reload nginx && sudo systemctl enable nginx`

## Verification
- Syntax check: `sudo nginx -t`
- Listening ports: `ss -tln | grep -E ':80|:443'`
