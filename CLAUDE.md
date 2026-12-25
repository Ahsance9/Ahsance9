# Ahsance9/Ahsance9

This repo holds Claude Code project config for the Ahsance9 GitHub account. There is no application code.

- `.claude/settings.json`: plugin marketplaces and enabled plugins. A new session installs what it lists.
- `.claude/skills/security-audit/`: vendored copy of Cloudflare's security-audit skill (MIT, commit 15939b9). Do not edit it by hand.
- `.claude/hooks/PostToolUse.sh`: checks that an edited `.json` file still parses.
- Keep secrets and machine-specific paths out of committed files. Personal overrides go in `CLAUDE.local.md` or `.claude/settings.local.json`, which git ignores.
