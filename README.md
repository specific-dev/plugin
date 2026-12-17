<img src="assets/logo.svg" alt="" width="56">

# Specific for coding agents

Run a full-stack app locally, give it a database, or deploy it and share a live URL. This plugin teaches agents to use the [Specific CLI](https://docs.specific.dev/installation) and its built-in documentation. It works in a terminal with the CLI installed. No MCP server or plugin dependencies are required.

## Install

Choose one method. Install the CLI separately and check it with `specific --version`.

### Codex

```sh
codex plugin marketplace add specific-dev/plugin
codex plugin add specific@specific-dev
```

### Claude Code

Run this in Claude Code on versions supporting single-step marketplace installs.

```text
/plugin install specific --marketplace specific-dev/plugin
```

Or add the marketplace first with `/plugin marketplace add specific-dev/plugin`, then run `/plugin install specific@specific-dev`.

### Cursor and other agents

The Cursor plugin includes rules for `specific.hcl` and `specific.local`, plus `/specific-dev` and `/specific-deploy` commands. To install just the [shared skill](skills/specific/SKILL.md) in a compatible agent, run the following in your project and select the agent.

```sh
npx skills add specific-dev/plugin --skill specific
```

## Try it

- “Run this app locally with Postgres using Specific. Keep everything local.”
- “Deploy this app to Specific and send me the public URL.”
- “Why did my last Specific deploy fail? Check the build logs without redeploying.”

For local work, the agent reads `specific docs`, edits `specific.hcl`, validates it with `specific check` and can run your app with `specific dev`. No account is needed. The CLI may download runtime dependencies and start local resources.

For an existing project, sign in with `specific login` or configure access in your environment. For a new app, `specific login --agent` can reuse existing credentials or register a temporary account for one free-tier project. **Claim a temporary account within 48 hours of registration to keep the app and data.** From the same terminal, run `specific claim --email <your-email>`, open the link, and enter the code directly in the CLI. Keep that session available until the claim is complete.

## Data and access

The plugin contains instructions, with no background process or installation hook. Your agent runs CLI commands with your terminal's permissions. Review project scripts before running them. The CLI can fetch documentation and updates. Cloud operations use Specific's API and authentication services. Deployment uploads the app's build context and configuration to Specific and may expose public endpoints. Check which files will be uploaded and keep secrets out of source control. Status and debugging commands can bring project details and build logs into your agent's context.

Released CLI builds with analytics enabled send usage events to PostHog, including CLI version, platform, a machine-derived identifier and, when available, user and project identifiers. The plugin adds no separate tracking. Keep API keys and verification codes out of chat.

For security issues, [report a vulnerability privately](https://github.com/specific-dev/plugin/security/advisories/new) or email [security@specific.dev](mailto:security@specific.dev). Please keep details out of public issues.

[Documentation](https://docs.specific.dev) · [Dashboard](https://dashboard.specific.dev) · [Report a non-security issue](https://github.com/specific-dev/plugin/issues) · [MIT license](LICENSE)

## Maintaining the Claude plugin

The Claude marketplace and directory both use the `claude/` folder. Submit `specific-dev/plugin` with branch `main` and plugin path `claude`. This keeps Cursor's `.mdc` rules outside the submission.

Edit shared skills, commands, the PNG logo and license at the repository root. Run `sh scripts/sync-claude.sh` to refresh their copies before committing. The script mirrors the skills and commands directories, so edits made only in those copies will be overwritten. CI checks that the copies match. Maintain the Claude README and plugin manifest directly in `claude/`.
