\# Problem 2 – Bash Scripting Tasks



This folder contains two Bash scripts developed for the AccuKnox DevOps assessment.



\## 1. System Health Monitoring



File: `system-health-monitor.sh`



Monitors system resources and displays:

\- CPU usage

\- Memory usage

\- Disk usage

\- Top running processes

\- Threshold-based health alerts



CPU, memory, and disk warnings are generated when usage exceeds 80%.



\### Execute



```bash

bash system-health-monitor.sh

```



\## 2. Application Health Checker



File: `application-health-check.sh`



Checks application availability using HTTP requests.



Features:

\- Checks application URL.

\- Retrieves HTTP response code.

\- Displays application UP or DOWN status.

\- Records results with timestamps in a log file.



\### Execute



```bash

bash application-health-check.sh https://example.com

```



Replace the URL with the application you want to monitor.



\## Technologies



\- Bash scripting

\- Linux commands

\- Docker for testing

\- curl

\- Ubuntu and Alpine Linux



Both scripts were tested successfully using Docker containers.

