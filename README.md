# Linux Health Monitor

A Bash script that monitors CPU, memory, and disk usage on a Linux system and logs the readings to a file with timestamps. Useful for lightweight system monitoring and building familiarity with Linux system tools.

## Features

- Captures current CPU usage, memory usage, and disk usage
- Timestamps every reading
- Appends results to a rotating log file
- Configurable warning thresholds for each metric
- Can be scheduled with cron for continuous monitoring

## Tech Stack

- Bash
- Core Linux utilities (top, free, df, awk, date)
- cron (for scheduled execution)

## Usage

```bash
chmod +x health_monitor.sh     # Make the script executable
./health_monitor.sh            # Run a single health check
```

To run automatically every 5 minutes, add to crontab:

```bash
*/5 * * * * /path/to/health_monitor.sh
```

## Log Output

Readings are written to `health.log` in the format:

```
[2026-07-01 14:32:01] CPU: 12% | MEM: 43% | DISK: 61%
```

## What I Learned

- Parsing live system metrics from Linux command-line tools
- Text processing with awk to extract specific values
- Writing timestamped logs and appending to files
- Scheduling recurring jobs with cron
- Setting threshold-based alerting logic in Bash

## Next Steps

- Add email or webhook alerts when a threshold is exceeded
- Track network I/O and process counts
- Output metrics in JSON for ingestion into a dashboard
