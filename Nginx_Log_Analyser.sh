#!/bin/bash

echo "==========================================="
echo "         NGINX LOG ANALYSER TOOL           "
echo "==========================================="
echo ""

# 1️⃣ Check that the user provided a log file
if [ -z "$1" ]; then
    echo "❌ Please provide a log file!"
    exit 1
fi

LOG_FILE=$1

# 2️⃣ Check if the file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "❌ The log file does not exist!"
    exit 1
fi

# 3️⃣ Top 5 IP addresses
echo "📌 Top 5 IP Addresses:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5
echo ""

# 4️⃣ Top 5 requested paths
echo "📌 Top 5 Requested Paths:"
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5
echo ""

# 5️⃣ Top 5 response status codes
echo "📌 Top 5 Response Status Codes:"
awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5
echo ""

# 6️⃣ Top 5 user agents
echo "📌 Top 5 User Agents:"
awk -F\" '{print $6}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5
echo ""
