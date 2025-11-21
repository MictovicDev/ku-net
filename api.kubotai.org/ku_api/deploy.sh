#!/bin/bash
set -e

echo "Starting deployment..."

# Navigate to project directory
cd ~/api.kubotai.org/ku_api  # Update this path based on pwd output

# Pull latest changes
echo "Pulling latest code..."
git pull origin main

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install/update dependencies
echo "Installing dependencies..."
pip install -r requirements.txt

# Run migrations
echo "Running migrations..."
python manage.py migrate --noinput

# Collect static files
echo "Collecting static files..."
python manage.py collectstatic --noinput --clear

# Restart application
echo "Restarting application..."
mkdir -p tmp
touch tmp/restart.txt

echo "Deployment completed successfully!"
