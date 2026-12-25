---
paths:
  - ".claude/settings.json"
---
# Adding a plugin

- Read the plugin's code before enabling it: hooks, MCP servers, install scripts and network calls. Name the reviewed commit in the commit message.
- After installing, check that the installed commit matches the reviewed one.
- Do not add settings that only work in a cloud container, such as `GSTACK_CHROMIUM_PATH`. They break on a normal computer.
- Every enabled skill's description is loaded in every session. Fewer plugins cost fewer tokens.
