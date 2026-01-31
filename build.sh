#!/bin/bash

# Simple build script for Tampermonkey extension
# This creates a Chrome extension that can be loaded in developer mode

set -e

echo "Building Tampermonkey extension..."

# Verify source directory exists
if [ ! -d "src" ]; then
    echo "Error: src/ directory not found!"
    exit 1
fi

# Clean up previous build
rm -rf rel
mkdir -p rel

# Copy source files
echo "Copying source files..."
if [ -n "$(ls -A src 2>/dev/null)" ]; then
    cp -r src/* rel/
else
    echo "Error: src/ directory is empty!"
    exit 1
fi

# Copy images
echo "Copying images..."
if [ -d "images" ] && [ -n "$(ls -A images 2>/dev/null)" ]; then
    mkdir -p rel/images
    cp -r images/* rel/images/
else
    echo "Warning: images/ directory is empty or missing"
fi

# Copy locales (i18n)
echo "Copying localization files..."
if [ -d "i18n" ] && [ -n "$(ls -A i18n 2>/dev/null)" ]; then
    mkdir -p rel/_locales
    cp -r i18n/* rel/_locales/
else
    echo "Warning: i18n/ directory is empty or missing"
fi

# Copy README and LICENSE
echo "Copying README and COPYING files..."
[ -f README.md ] && cp README.md rel/README || echo "Warning: README.md not found"
[ -f COPYING ] && cp COPYING rel/COPYING || echo "Warning: COPYING not found"

# Copy manifest
echo "Copying manifest..."
if [ -f "build_sys/manifest.json.google.com" ]; then
    cp build_sys/manifest.json.google.com rel/manifest.json
else
    echo "Error: build_sys/manifest.json.google.com not found!"
    exit 1
fi

# Clean up temp files
echo "Cleaning up temporary files..."
find rel -name ".svn" -type d -exec rm -rf {} + 2>/dev/null || true
find rel -name "*.*~" -delete 2>/dev/null || true
find rel -name "*.diff" -delete 2>/dev/null || true

echo ""
echo "Build complete!"
echo ""
echo "To load the extension in Chrome:"
echo "1. Open Chrome and navigate to chrome://extensions/"
echo "2. Enable 'Developer mode' in the top right"
echo "3. Click 'Load unpacked'"
echo "4. Select the 'rel' directory"
echo ""
