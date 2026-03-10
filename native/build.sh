#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
DIST_DIR="$ROOT_DIR/dist/native"

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Warning: Native EventKit helper can only be built on macOS"
    echo "Skipping native build - AppleScript fallback will be used"
    mkdir -p "$DIST_DIR"
    echo "# Native helper skipped - non-macOS environment" > "$DIST_DIR/fantastical-helper"
    exit 0
fi

echo "Building FantasticalHelper.swift..."

mkdir -p "$DIST_DIR"

swiftc -O -o "$DIST_DIR/fantastical-helper" \
    "$SCRIPT_DIR/FantasticalHelper.swift" \
    -framework EventKit \
    -framework Foundation

echo "Built: $DIST_DIR/fantastical-helper"