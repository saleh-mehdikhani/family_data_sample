#!/bin/bash

# Exit on any error
set -e

echo "Starting build process for family tree project..."

# Create a temporary directory for fam-tool
TEMP_DIR=$(mktemp -d)
echo "Created temporary directory: $TEMP_DIR"

# Clone the fam-tool repository
echo "Cloning fam-tool repository..."
git clone https://github.com/saleh-mehdikhani/fam-tool.git "$TEMP_DIR/fam-tool"

# Navigate to the fam-tool directory
cd "$TEMP_DIR/fam-tool"

# Create and activate virtual environment
echo "Setting up Python virtual environment..."
python3 -m venv .venv
source .venv/bin/activate

# Install fam-tool in editable mode
echo "Installing fam-tool..."
pip install -e .

# Navigate back to the project directory
cd "$OLDPWD"

# Add fam-tool to PATH for this session
export PATH="$TEMP_DIR/fam-tool/.venv/bin:$PATH"

# Activate the virtual environment for fam command
source "$TEMP_DIR/fam-tool/.venv/bin/activate"

# Run fam export to generate the build files
echo "Running fam export to generate build files..."
fam export

echo "Build process completed successfully!"
echo "Generated files are in the 'build' directory"

# Clean up temporary directory
echo "Cleaning up temporary files..."
rm -rf "$TEMP_DIR"

echo "Build script finished!"