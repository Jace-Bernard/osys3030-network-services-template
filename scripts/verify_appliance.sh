#!/bin/bash
# ==============================================================================
# OSYS3030 - Enterprise Network Appliance Verification Suite (Phase 1 & Phase 2)
# ==============================================================================

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'
FAIL_COUNT=0

check() {
  local description="$1"
  shift
  if eval "$@" >/dev/null 2>&1; then
    printf "  %-60s [ ${GREEN}PASS${NC} ]\n" "$description"
  else
    printf "  %-60s [ ${RED}FAIL${NC} ]\n" "$description"
    FAIL_COUNT=$((FAIL_COUNT + 1))
  fi
}

echo "=========================================================="
echo "  OSYS3030 Enterprise Appliance Verification Suite"
echo "=========================================================="

echo "--- 1. Core Networking (DNS, DHCP, SSH, Firewall) ---"
check "BIND9 DNS service (named) is active" "systemctl is-active --quiet named"
check "BIND9 configuration syntax (named-checkconf)" "named-checkconf"
check "DNS listening on port 53" "ss -tuln | grep -q ':53 '"
check "Local DNS resolution for innovate.lab" "dig @127.0.0.1 ns1.innovate.lab +short | grep -q '10.'"

check "Kea DHCPv4 service is active" "systemctl is-active --quiet kea-dhcp4-server"
check "Kea configuration syntax (kea-dhcp4 -t)" "kea-dhcp4 -t /etc/kea/kea-dhcp4.conf"
check "DHCP listening on UDP port 67" "ss -uln | grep -q ':67 '"

check "OpenSSH service/socket is active" "systemctl is-active --quiet ssh || systemctl is-active --quiet ssh.socket"
check "SSH listening on TCP port 22" "ss -tln | grep -q ':22 '"

check "UFW firewall is active" "systemctl is-active --quiet ufw && ufw status | grep -q 'Status: active'"
check "IPv4 packet forwarding enabled" "sysctl net.ipv4.ip_forward | grep -q '1'"
check "iptables NAT MASQUERADE rule present" "iptables -t nat -L POSTROUTING -v -n | grep -q 'MASQUERADE'"

echo "--- 2. Web & Reverse Proxy (Nginx) ---"
check "Nginx service is active" "systemctl is-active --quiet nginx"
check "Nginx configuration syntax (nginx -t)" "nginx -t"
check "Nginx listening on HTTP/HTTPS (80/443)" "ss -tln | grep -qE ':80 |:443 '"

echo "--- 3. Storage & Directory Services (LVM, Samba, SSSD) ---"
check "LVM volume mounted at /srv/storage/engineering" "df -h /srv/storage/engineering"
check "Samba SMB daemon (smbd) is active" "systemctl is-active --quiet smbd"
check "Samba listening on TCP port 445" "ss -tln | grep -q ':445 '"
check "SSSD service is active" "systemctl is-active --quiet sssd"
check "OpenLDAP/SSSD resolves user 'alice'" "getent passwd alice"

echo "--- 4. Observability (SNMPv3 & rsyslog) ---"
check "SNMP daemon (snmpd) is active" "systemctl is-active --quiet snmpd"
check "SNMP listening on UDP port 161" "ss -uln | grep -q ':161 '"
check "rsyslog service is active" "systemctl is-active --quiet rsyslog"
check "rsyslog listening on port 514" "ss -tuln | grep -q ':514 '"

echo "--- 5. VPN Remote Access (WireGuard) ---"
check "WireGuard interface (wg-quick@wg0) is active" "systemctl is-active --quiet wg-quick@wg0"
check "WireGuard listening on UDP port 51820" "ss -uln | grep -q ':51820 '"

echo "=========================================================="
if [ "$FAIL_COUNT" -eq 0 ]; then
  echo -e "  ${GREEN}All Phase 1 & Phase 2 health checks passed!${NC}"
  exit 0
else
  echo -e "  ${RED}$FAIL_COUNT check(s) failed. Review service configs.${NC}"
  exit 1
fi
