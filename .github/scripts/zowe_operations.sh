#!/bin/bash

set -euo pipefail

LOWERCASE_USERNAME=$(echo "$ZOWE_USERNAME" | tr '[:upper:]' '[:lower:]')

USS_DIR="/z/$LOWERCASE_USERNAME/cobolcheck"

echo "Testing connection to z/OSMF..."
zowe zosmf check status

echo "Checking directory..."
zowe zos-files list uss-files "$USS_DIR"

echo "Uploading COBOL Check..."
zowe zos-files upload dir-to-uss \
    "./cobol-check" \
    "$USS_DIR" \
    --recursive \
    --binary-files "cobol-check-0.2.19.jar"

echo "Verifying upload..."
zowe zos-files list uss-files "$USS_DIR"

echo "Upload completed successfully."

echo "Uploading mainframe operations script..."

zowe zos-files upload file-to-uss \
    ".github/scripts/mainframe_operations.sh" \
    "$USS_DIR/mainframe_operations.sh"

echo "Verifying upload..."

zowe zos-files list uss-files "$USS_DIR"
