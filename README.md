# Service Watchdog Script

Checks a systemd service and restarts it if it is not active.

## Features
- Log file output
- Dry-run protection
- Simple to use from cron

## Usage
```bash
DRY_RUN=true ./service_watchdog.sh nginx
```

## Disclaimer
With dry-run disabled, this tool attempts to restart services using `sudo`.
