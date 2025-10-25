#!/bin/bash

# Load environment variables from .env
set -a
source .env
set +a

# Create database if it doesn't exist
mysql -u $DB_USER -p"$DB_PASSWORD" -e "CREATE DATABASE IF NOT EXISTS $DB_NAME;"

# Run migration
goose -dir migrations up -h $DB_HOST -p $DB_PORT -u $DB_USER -p "$DB_PASSWORD" $DB_NAME

# Check if setup was successful
if [ $? -eq 0 ]; then
    echo "Database setup and migration completed successfully."
else
    echo "Database setup or migration failed."
    exit 1
fi