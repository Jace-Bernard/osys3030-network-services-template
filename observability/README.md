# SNMPv3 & rsyslog Observability
## Architecture
- **SNMPv3**: `snmpd` configured with `authPriv` (SHA authentication + AES encryption) on UDP 161.
- **Central Logging**: `rsyslog` collects and forwards appliance system and service logs.

## Recovery & Verification
1. Deploy configs: `sudo cp snmpd.conf /etc/snmp/snmpd.conf && sudo cp rsyslog.conf /etc/rsyslog.conf`
2. Restart services: `sudo systemctl restart snmpd rsyslog`
3. Test SNMPv3: `snmpwalk -v3 -l authPriv -u <USER> -a SHA -A <AUTH_PASS> -x AES -X <PRIV_PASS> 127.0.0.1 system`
