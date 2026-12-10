# LVM Storage, Samba & OpenLDAP/SSSD

## Build
- **LVM Storage**: Volume group `vg_storage` mounted at `/srv/storage/engineering` via `/etc/fstab`.
- **Directory & File Sharing**: `sssd` authenticates OpenLDAP users (`alice`), and `smbd` serves the `[Engineering]` share over TCP 445.

## Recovery & Verification
1. Deploy configs: `sudo cp smb.conf /etc/samba/smb.conf && sudo cp sssd.conf /etc/sssd/sssd.conf && sudo chmod 600 /etc/sssd/sssd.conf`
2. Restart services: `sudo systemctl restart sssd smbd`
3. Verify mount & user lookup: `df -h /srv/storage/engineering && getent passwd alice`
