# Building Tampermonkey

This guide explains how to build and run the Tampermonkey extension from source.

## Quick Start

Simply run the build script:

```bash
chmod +x build.sh  # Make the script executable (only needed once)
./build.sh
```

This will create a `rel` directory containing the built extension.

## Loading the Extension in Chrome

1. Open Google Chrome
2. Navigate to `chrome://extensions/`
3. Enable **Developer mode** (toggle in the top right corner)
4. Click **Load unpacked**
5. Select the `rel` directory created by the build script
6. The Tampermonkey extension is now installed and ready to use!

## Requirements

- Bash shell (Linux, macOS, WSL on Windows, or Cygwin)
- Google Chrome or Chromium browser

## What the Build Does

The build script:
- Copies source files from `src/` to `rel/`
- Copies images from `images/` to `rel/images/`
- Copies localization files from `i18n/` to `rel/_locales/`
- Copies the manifest file
- Cleans up temporary files

No compilation or minification is performed in the basic build.

## Troubleshooting

If you encounter any issues:
- Make sure the build script has execute permissions: `chmod +x build.sh`
- Ensure all source files are present in the repository
- Check that Chrome Developer mode is enabled when loading the extension
