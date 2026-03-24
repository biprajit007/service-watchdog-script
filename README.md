# service-watchdog-script

A Bash watchdog for systemd services that logs health state and optionally restarts a service when it is not active.

## Key features

- Checks service state with systemctl
- Appends results to a log file
- Defaults to DRY_RUN=true before attempting a restart

## Project structure

- `service_watchdog.sh` — Service check and optional restart logic

## Requirements

- Bash
- systemctl
- sudo privileges if performing restarts

## Setup

```bash
git clone https://github.com/biprajit007/service-watchdog-script.git
cd service-watchdog-script
chmod +x service_watchdog.sh
```

## Usage

### Check ssh service safely

```bash
./service_watchdog.sh ssh
```

### Allow restart attempts

```bash
DRY_RUN=false LOG_FILE=./watchdog.log ./service_watchdog.sh nginx
```

## Safety notes

- Leaving DRY_RUN=true is recommended until you trust the service name and restart behavior.
- Automatic restarts can hide recurring failures if you do not monitor the log file.

## Limitations / next improvements

- systemd-only
- No notification hooks or restart backoff logic
