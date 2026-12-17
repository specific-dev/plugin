<img src=".claude-plugin/icon.png" alt="" width="56">

# Specific for Claude Code

Run a full-stack app locally, give it a database, or deploy it and share a live URL. This plugin teaches agents to use the [Specific CLI](https://docs.specific.dev/installation) and its built-in documentation. It works in a terminal with the CLI installed. No MCP server or plugin dependencies are required.

## Install

Install the CLI separately and check it with `specific --version`.

Run this in Claude Code on versions supporting single-step marketplace installs.

```text
/plugin install specific --marketplace specific-dev/plugin
```

Or add the marketplace first with `/plugin marketplace add specific-dev/plugin`, then run `/plugin install specific@specific-dev`.

## Try it

- “Run this app locally with Postgres using Specific. Keep everything local.”
- “Deploy this app to Specific and send me the public URL.”
- “Why did my last Specific deploy fail? Check the build logs without redeploying.”

For local work, the agent reads `specific docs`, edits `specific.hcl`, validates it with `specific check` and can run your app with `specific dev`. No account is needed. The CLI may download runtime dependencies and start local resources.

For an existing project, sign in with `specific login` or configure access in your environment. For a new app, `specific login --agent` can reuse existing credentials or register a temporary account for one free-tier project. **Claim a temporary account within 48 hours of registration to keep the app running.** Otherwise the account expires and resource cleanup begins. Some registration, deployment and build records remain. From the same terminal, run `specific claim --email <your-email>`, open the link, and enter the code directly in the CLI. Keep that session available until the claim is complete.

## Data and access

The plugin gives your agent instructions. Your agent runs commands with your terminal's permissions and may read project files, command output and build logs. Keep credentials and verification codes out of chat. The CLI can check for updates, fetch documentation and contact Specific and [WorkOS](https://workos.com/legal/privacy) for account access.

**Deployment** uploads configuration and source files to Specific. Review the widest build context, including parent folders, tracked files and untracked files that Git allows. Check examples and build output for secrets. Your app may expose public endpoints. Signing out or removing the plugin leaves cloud resources in place.

**CLI analytics** can send command names, versions, platform, deployment outcomes, a device identifier and, when available, user and project IDs to [PostHog](https://posthog.com/privacy). Device activity can be linked to your account. The plugin adds no separate tracking.

With CLI 0.1.250 or later, use `specific --no-analytics check` for one command or set `SPECIFIC_NO_ANALYTICS=1` in your agent's environment for all commands. Older versions may ignore this setting. Opting out leaves existing events, service requests and referral reporting unchanged.

**Referrals** can trigger a report to [Freebuff](https://freebuff.com/privacy-policy) when a referred user signs up, claims an account or their organization first deploys successfully. Reports can include referral and user identifiers, event type and time.

**Feedback** is optional. If enabled in [user settings](https://dashboard.specific.dev/user-settings), feedback sent through the CLI can include your message, account details, CLI version and project context.

For security issues, [report a vulnerability privately](https://github.com/specific-dev/plugin/security/advisories/new) or email [security@specific.dev](mailto:security@specific.dev). Please keep details out of public issues.

[Documentation](https://docs.specific.dev) · [Dashboard](https://dashboard.specific.dev) · [Report a non-security issue](https://github.com/specific-dev/plugin/issues) · [MIT license](LICENSE)
