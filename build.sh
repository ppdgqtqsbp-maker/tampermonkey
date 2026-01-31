#!/bin/bash

# Simple build script for Tampermonkey extension
# This creates a Chrome extension that can be loaded in developer mode

set -e

echo "Building Tampermonkey extension..."

# Clean up previous build
rm -rf rel
mkdir -p rel

# Copy source files
echo "Copying source files..."
cp -r src/* rel/

# Copy images
echo "Copying images..."
mkdir -p rel/images
cp -r images/* rel/images/

# Copy locales (i18n)
echo "Copying localization files..."
mkdir -p rel/_locales
cp -r i18n/* rel/_locales/

# Copy README and LICENSE
echo "Copying README and COPYING files..."
cp README.md rel/README
cp COPYING rel/COPYING

# Copy manifest
echo "Copying manifest..."
cp build_sys/manifest.json.google.com rel/manifest.json

# Clean up temp files
echo "Cleaning up temporary files..."
find rel -name "*.svn" -exec rm -rf {} + 2>/dev/null || true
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
