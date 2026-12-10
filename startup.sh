#!/bin/bash

# Exit on error
set -e

echo "Starting Flask application..."

# Optional: Add any pre-startup steps here
# Example: Run database migrations
# echo "Running database migrations..."
# python sid_server.py db upgrade

# Optional: Add health check or setup tasks
# Example: Wait for database
# until python -c "import flask; flask.app.app" &>/dev/null; do
#     sleep 1
# done

# Start Gunicorn
exec gunicorn -b 0.0.0.0:5000 -w 2 --threads 4 --access-logfile - --log-level debug 'flaskr:create_app()'