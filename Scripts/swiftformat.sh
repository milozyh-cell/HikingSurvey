#!/bin/bash
set -euo pipefail

# Resolve project root (directory containing this script's parent)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Check for swiftformat
if ! command -v swiftformat >/dev/null 2>&1; then
  echo "warning: SwiftFormat not installed. Install with: brew install swiftformat" >&2
  exit 0 # Don't fail the build, just warn
fi

# Run SwiftFormat in place using .swiftformat if present
echo "Running SwiftFormat..."
"$(command -v swiftformat)" "$PROJECT_ROOT" --quiet || {
  echo "error: SwiftFormat failed" >&2
  exit 1
}

echo "SwiftFormat completed"

