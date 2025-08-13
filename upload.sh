#!/bin/bash
set -e

echo "Starting file upload..."
scp -i "$SSH_KEY" files/sample.txt user@your-server:/path/to/destination
echo "Upload complete!"
