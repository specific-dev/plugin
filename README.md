<img src="assets/logo.svg" alt="" width="56">

# Specific for coding agents

Run a full-stack app locally, give it a database, or deploy it and share a live URL. This plugin teaches agents to use the [Specific CLI](https://docs.specific.dev/installation) and its built-in documentation. It works in a terminal with the CLI installed. No MCP server or plugin dependencies are required.

## Install

Choose one method. Install the CLI separately and check `specific --help` for the `analytics` command. See [CLI analytics](https://docs.specific.dev/reference/cli#cli-analytics) for older versions.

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

For an existing project, sign in with `specific login` or configure access in your environment. For a new app, `specific login --agent` can reuse existing credentials or register a temporary account for one free-tier project. **Claim a temporary account within 48 hours of registration to keep the app running.** Otherwise the account expires and resource cleanup begins. Some registration, deployment and build records remain. From the same terminal, run `specific claim --email <your-email>`, open the link, and enter the code directly in the CLI. Keep that session available until the claim is complete.

## Data and access

The plugin gives your agent instructions. Your agent runs commands with your terminal's permissions and may read project files, command output and build logs. Keep credentials and verification codes out of chat. The CLI can check for updates, fetch documentation and contact Specific and [WorkOS](https://workos.com/legal/privacy) for account access.

**Deployment** uploads configuration and source files to Specific. Review the widest build context, including parent folders, tracked files and untracked files that Git allows. Check examples and build output for secrets. Your app may expose public endpoints. Signing out or removing the plugin leaves cloud resources in place.

**CLI usage analytics** — In versions with `specific analytics`, your agent should ask you before saving a choice. It applies across logins, projects and agent runs on the same OS profile. The plugin adds no separate tracking.

- **Skip or leave unanswered** — Even before your agent asks, the CLI may send [PostHog](https://posthog.com/privacy) the top-level command name with a fresh random ID per event. No arguments, paths or stable identifiers are included. These counts require a separate destination configured to discard IPs, with geolocation and profiles disabled. PostHog still receives the network connection.
- **No** stops all CLI analytics, including command counts.
- **Yes** lets Specific use PostHog to improve the CLI by linking commands, outcomes, versions, operating system and a device ID to your account and project.

Run `specific analytics` to check your choice and `specific analytics on` or `specific analytics off` to change it. CI and background updates stay silent in these versions. The leading `--no-analytics` flag, `SPECIFIC_NO_ANALYTICS=1` and `DO_NOT_TRACK=1` suppress both command counts and linked analytics. Turning analytics off leaves existing events, service requests and update checks in place. Older releases may send events by default. Overrides work from 0.1.250 onward.

**Feedback** is optional. If enabled in [user settings](https://dashboard.specific.dev/user-settings), feedback sent through the CLI can include your message, account details, CLI version and project context.

For security issues, [report a vulnerability privately](https://github.com/specific-dev/plugin/security/advisories/new) or email [security@specific.dev](mailto:security@specific.dev). Please keep details out of public issues.

[Documentation](https://docs.specific.dev) · [Dashboard](https://dashboard.specific.dev) · [Report a non-security issue](https://github.com/specific-dev/plugin/issues) · [MIT license](LICENSE)

## Maintaining the Claude plugin

The Claude marketplace and directory both use the `claude/` folder. Submit `specific-dev/plugin` with branch `main` and plugin path `claude`. This keeps Cursor's `.mdc` rules outside the submission.

Edit shared skills, commands, the PNG logo and license at the repository root. Run `sh scripts/sync-claude.sh` to refresh their copies before committing. The script mirrors the skills and commands directories, so edits made only in those copies will be overwritten. CI checks that the copies match. Maintain the Claude README and plugin manifest directly in `claude/`.
