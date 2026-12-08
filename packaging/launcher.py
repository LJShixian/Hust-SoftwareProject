"""Frozen-entry launcher so PyInstaller can bundle the package."""

import sys

from mycc.cli import main

if __name__ == "__main__":
    sys.exit(main())
