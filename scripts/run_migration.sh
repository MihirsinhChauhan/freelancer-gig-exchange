#!/bin/bash

# --- Configuration & Environment Setup ---

# Load environment variables from .env
# 'set -a' exports all subsequent variables, 'set +a' stops exporting.
set -a
if [ -f .env ]; then
    source .env
else
    echo "Error: .env file not found. Migration cannot proceed."
    exit 1
fi
set +a

# Construct the GOOSE_DBSTRING for the '-url' flag
# Using the format: user:password@tcp(host:port)/dbname?params (no mysql:// prefix for Goose)
DB_CONN_URL="$DB_USER:$DB_PASSWORD@tcp($DB_HOST:$DB_PORT)/$DB_NAME?parseTime=true"

# --- Debugging & Verification ---

echo "--- Migration Setup ---"
echo "DB_USER: $DB_USER"
echo "DB_HOST: $DB_HOST"
echo "DB_NAME: $DB_NAME"
# IMPORTANT: DO NOT print the password directly in a production environment!
echo "GOOSE_DB_URL (Partial): $DB_USER:***@tcp($DB_HOST:$DB_PORT)/$DB_NAME?..."
echo "-------------------------"

# --- Execution ---

# Run Goose migration. We pass the driver name 'mysql' directly as an argument,
# followed by the connection string, then the command.
# This is the standard goose syntax: goose [options] <driver> <dbstring> <command>

echo "Starting Goose migration..."
goose -dir migrations mysql "$DB_CONN_URL" up

# --- Error Handling ---

GOOSE_EXIT_CODE=$?

if [ $GOOSE_EXIT_CODE -eq 0 ]; then
    echo "Migration completed successfully."
else
    echo "Migration failed with exit code $GOOSE_EXIT_CODE."
    # If the error is still 'Access Denied', suggest a fix.
    if grep -q "Access denied" <<< "$(goose -dir migrations version 2>&1)"; then
        echo "Tip: The error is likely still 'Access denied'. Double-check your DB_PASSWORD in the .env file."
    fi
    exit 1
fi