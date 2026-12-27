# OpenCode 2

`opencode.jsonc` uses native v2 providers, agents, MCP servers, and plugin lists.
`cli.json` is the global terminal configuration. Its existing Ayu theme and
session preferences are retained, with supported keybind, scrolling, mouse,
and attention settings migrated from v1. Git history retains the old terminal
configuration and migration backup.

The pinned quota package is configured for both its server and terminal
entrypoints. Runtime dependency artifacts are ignored.

Ponytail is loaded from `@dietrichgebert/ponytail`.
The Anthropic provider uses the local proxy at `127.0.0.1:8787`.
Build, plan, and full-audit use GPT-6.1 Sol; the default and focused review use
GPT-6 Luna. The remote scribe removal is retained.
Caveman is available as the standalone `caveman` skill.

V2 ignores `server` in the main config. To restore the previous fixed port:

```sh
opencode service set port 4096
opencode service start
```

These commands change the background service and may stop existing sessions.
`service.json` contains machine-local credentials and is ignored by Git.

V2 currently does not run LSP servers or produce LSP diagnostics. Use project
lint, typecheck, or compiler commands instead.

Provider and MCP credentials use `OPENROUTER_API_KEY`,
`DEEPSEEK_API_KEY`, and `GITHUB_PERSONAL_ACCESS_TOKEN`.

References: [v2 migration](https://opencode.ai/v2/docs/migrate-v1),
[terminal settings](https://opencode.ai/v2/docs/cli/config),
[service settings](https://opencode.ai/v2/docs/cli/web/).
