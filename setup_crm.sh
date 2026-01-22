#!/bin/bash
echo "Setting up VIP Car Wash Mini CRM..."

# Check if running in the correct directory
if [ ! -f "app.py" ]; then
    echo "Error: Please run this script from the mini-crm directory."
    exit 1
fi

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
else
    echo "Virtual environment already exists."
fi

# Activate venv
source venv/bin/activate

# Install requirements
if [ -f "requirements.txt" ]; then
    echo "Installing dependencies..."
    pip install -r requirements.txt
else
    echo "Error: requirements.txt not found!"
    exit 1
fi

# Initialize database
if [ -f "database.py" ]; then
    echo "Initializing database..."
    # Assuming database.py runs initialization on main, based on analysis
    python3 database.py
else
    echo "Warning: database.py not found. Skipping initialization."
fi

# Check for credentials
if [ ! -f "credentials.json" ]; then
    echo "----------------------------------------------------------------"
    echo "WARNING: credentials.json not found."
    echo "Google Contact syncing will not work until you add this file"
    echo "to the mini-crm directory."
    echo "----------------------------------------------------------------"
fi

echo "Setup complete! Run ./start_crm.sh to launch the application."
