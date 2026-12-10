#!/bin/bash

set -euo pipefail

LOWERCASE_USERNAME=$(echo "$ZOWE_USERNAME" | tr '[:upper:]' '[:lower:]')

echo "Testing connection to z/OSMF..."
zowe zosmf check status

echo "Listing home directory..."
zowe zos-files list uss-files "/z/$LOWERCASE_USERNAME"

echo "Connection test completed successfully."

echo "Creating COBOL Check directory..."

zowe zos-files create uss-directory \
    "/z/$LOWERCASE_USERNAME/cobolcheck"

echo "Verifying directory..."

zowe zos-files list uss-files \
    "/z/$LOWERCASE_USERNAME/cobolcheck"
