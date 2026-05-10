### Command: journalctl

When something breaks on your server and `systemctl status` doesn't give you enough information, `journalctl` allows you to read the detailed system logs.

**Common Usage:**
To see the most recent log entries for the entire system:
`journalctl -xe`

To see logs specifically for the Apache service:
`journalctl -u apache2.service`
