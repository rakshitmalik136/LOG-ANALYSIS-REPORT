# Log Analyzer Tool

## Overview

A Bash-based log analysis tool designed to parse large log files, detect critical events (errors, warnings, failures), and generate actionable insights. This project simulates real-world DevOps log monitoring and debugging workflows.

---

## Features

- Keyword-based log scanning (ERROR, WARNING, FAILED, etc.)
- Total log line count
- Error / Warning / Failure count
- Most frequent error detection
- Last occurrence tracking
- Input validation (file existence check)

---

## Tech Stack

- **OS:** Linux (Fedora/Ubuntu)
- **Language:** Bash Scripting
- **CLI Tools:** `grep`, `awk`, `wc`, `sort`, `uniq`

---

## How It Works

1. Accepts a log file as input
2. Optionally accepts a keyword (default: `"error"`)
3. Scans the log file using `grep`
4. Counts occurrences and extracts insights
5. Displays a structured report

---

## Project Structure

```
Log_Analyzer_Tool/
│── script.sh
│── sample.log
│── README.md
```

---

## Usage

**Run with default keyword (`error`)**
```bash
./script.sh /var/log/messages
```

**Run with custom keyword**
```bash
./script.sh /var/log/messages failed
```

**Run with custom log file**
```bash
./script.sh sample.log warning
```
---

## Cron

**Schedule the job with cron**
```bash
crontab -e
*/5 * * * * ./script.sh <log_file> <keyword> 
```

---

## Sample Output

```
===== LOG ANALYSIS REPORT =====

File: /var/log/messages
Keyword: error
Total Lines: 1200
Matches Found: 45

Last Match:
Apr 15 10:45:22 system error: connection timeout

================================
```

---

## Future Improvements

- Add real-time log monitoring
- Integrate with Docker container logs
- Build a web-based dashboard
- Add alert system (email/Slack)

---

##  Author

**Rakshit Malik**
