#!/bin/bash

# Check if running in the correct directory
if [ ! -f "app.py" ]; then
    echo "Error: Please run this script from the mini-crm directory."
    exit 1
fi

# Activate venv
if [ -d "venv" ]; then
    source venv/bin/activate
else
    echo "Virtual environment not found. Please run setup_crm.sh first."
    exit 1
fi

# Run app
echo "Starting Mini CRM..."
python3 app.py
