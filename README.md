# Technical Test Solution

This repository contains the solution for the Technical Test, covering Backend, Automation, and Data Processing.

## Structure

- `backend/`: Node.js Express server.
- `automation/`: Shell scripts for Cron jobs (Data Collection & Cleansing).
- `data_processing/`: SQL queries.

## 1. Backend Development

A simple Node.js/Express server that stores data in-memory.

**Setup & Run:**

```bash
npm install
npm start
```

The server runs on `http://localhost:3000`.

**API Endpoints:**

- `POST /api/data`: Send JSON body to save data.
- `GET /api/data`: Retrieve saved data.

## 2. Automation Testing

Scripts located in `automation/`.

- `collect_data.sh`: Collects data from a resource and saves it to `/home/cron` (configurable) with timestamped filename.
- `clean_data.sh`: Deletes files older than 30 days in the target directory.

**Cron Setup (Linux):**
Add the following to your crontab (`crontab -e`):

```cron
# Collect data at 08:00, 12:00, 15:00
0 8,12,15 * * * /path/to/automation/collect_data.sh

# Clean data once a month (e.g., 1st of month at 00:00)
0 0 1 * * /path/to/automation/clean_data.sh
```

## 3. Data Processing

SQL queries answering the 5 requirements are located in `data_processing/queries.sql`.
