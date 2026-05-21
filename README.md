# Linux System Health Monitor 

A bash script that monitors CPU, memory, and disk usage and logs snapshots to a file every 10 seconds. 

## What it does 
- Checks CPU usage percentage 
- Checks RAM used vs total 
- Checks disk space used 
- Timestamps every snapshot 
- Saves everything to a log file

## How to run it 
1. Clone this repository 
2. Make the script executable: chmod +x health_monitor.sh 
3. Run it: bash health_monitor.sh 
4. Watch the log live: tail -f ~/health_log.txt 

## What I learned 
- Writing bash scripts in WSL Ubuntu 
- Uing free, df, and top to read system data 
- Extracting values with awk and grep 
- Redirecting output to log files 
- Debugging WSL-specific issues
