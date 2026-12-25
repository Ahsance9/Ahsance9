#!/usr/bin/env bash
# Flag an edit that leaves a JSON file unparseable: a broken settings.json silently drops every plugin.
# shortcut: skips the check when python3 is missing, install Python to enable it.
command -v python3 >/dev/null || exit 0
python3 -c '
import json, sys
path = json.load(sys.stdin).get("tool_input", {}).get("file_path", "")
if not path.endswith(".json"):
    sys.exit(0)
try:
    with open(path, encoding="utf-8") as fh:
        json.load(fh)
except OSError:
    sys.exit(0)
except ValueError as err:
    print(f"{path} is not valid JSON: {err}", file=sys.stderr)
    sys.exit(2)
'
