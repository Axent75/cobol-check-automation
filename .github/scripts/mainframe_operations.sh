#!/bin/sh

# mainframe_operations.sh

set -eu

# Set up Java environment
export JAVA_HOME=/usr/lpp/java/J17.0_64
export PATH="$JAVA_HOME/bin:$PATH"

# Get mainframe username
ZOWE_USERNAME=$(id -un | tr '[:lower:]' '[:upper:]')

# Check Java availability
java -version

# Change to COBOL Check directory
cd "$HOME/cobolcheck"
echo "Changed to $(pwd)"

# Function to generate COBOL test program
run_cobolcheck() {
    program=$1
    member=$2

    echo "Running COBOL Check for $program"

    # Remove previously generated test program
    rm -f 'testruns/CC##99.CBL'

    # Generate COBOL test program
    java -jar bin/cobol-check-0.2.19.jar -p "$program"

    # Check and copy generated test program
    if [ -s 'testruns/CC##99.CBL' ]; then
        cp -T 'testruns/CC##99.CBL' \
            "//'${ZOWE_USERNAME}.CBL($member)'"

        echo "Copied test program to ${ZOWE_USERNAME}.CBL($member)"
    else
        echo "Generated COBOL test program not found"
        exit 1
    fi

    # Check and copy JCL
    if [ -s "${member}.JCL" ]; then
        cp -T "${member}.JCL" \
            "//'${ZOWE_USERNAME}.JCL($member)'"

        echo "Copied JCL to ${ZOWE_USERNAME}.JCL($member)"
    else
        echo "JCL file ${member}.JCL not found or empty"
        exit 1
    fi
}

# Generate COBOL test programs
run_cobolcheck NUMBERS NUMTEST
run_cobolcheck EMPPAY EMPTEST
run_cobolcheck DEPTPAY DEPTTEST

echo "Mainframe operations completed"
