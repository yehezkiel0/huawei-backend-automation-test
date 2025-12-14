# Setup and Configuration Guide

## Prerequisites

- Node.js & npm installed.
- Bash environment (Linux/MacOS or Git Bash/WSL on Windows) for automation scripts.
- A SQL database interface (to run queries).

## Backend Setup

1. **Install Dependencies**
   Open a terminal in the root directory and run:

   ```bash
   npm install
   ```

2. **Start Server**

   ```bash
   npm start
   ```

   Server will start at port 3000.

3. **Testing API**
   Use Postman or curl:

   ```bash
   # Save Data
   curl -X POST http://localhost:3000/api/data \
     -H "Content-Type: application/json" \
     -d '{"name": "Test Data", "value": 123}'

   # Retrieve Data
   curl http://localhost:3000/api/data
   ```

## Automation Setup

1. **Permissions**
   Ensure scripts are executable:

   ```bash
   chmod +x automation/collect_data.sh
   chmod +x automation/clean_data.sh
   ```

2. **Configuration**
   Edit `TARGET_DIR` in the scripts if you are not using `/home/cron`.

3. **Scheduling (Cron)**
   Open crontab:
   ```bash
   crontab -e
   ```
   Add the schedules provided in the README.

## Data Processing

1. Open `data_processing/queries.sql`.
2. Execute the queries in your SQL environment (e.g., MySQL, PostgreSQL).
   - Note: The `INSERT` and `UPDATE` statements assume an `employees` table exists.
