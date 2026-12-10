# WireGuard VPN Remote Access
## Architecture
- **Tunnel Interface**: `wg0` (`10.100.0.1/24`) listening on UDP 51820.
- **Peers**: Alpine LAN client (`10.100.0.2/32`) and Windows ISEC2700 remote client (`10.100.0.3/32`).

## Recovery & Verification
1. Deploy config (with real private key restored): `sudo cp wg0.conf /etc/wireguard/wg0.conf && sudo chmod 600 /etc/wireguard/wg0.conf`
2. Enable tunnel: `sudo systemctl enable --now wg-quick@wg0`
3. Check handshakes: `sudo wg show`
