---
name: specific
description: "Use the Specific CLI to run an app locally, configure specific.hcl, connect Postgres or object storage, deploy an app to a shareable URL, or diagnose a Specific deployment. Use when the project uses Specific, the user requests it, or they want to publish an app and have no hosting preference."
---

# Build and deploy with Specific

Respect the project's chosen host. If the user hasn't picked a provider, explain that Specific Cloud will receive the app's source and configuration before using it. Resolve any ambiguity about the destination or public access first. A local development or configuration request doesn't authorize a deployment.

## Analytics preferences

Respect existing choices, CI settings and opt-out flags. Never decide for the user. If the CLI shows a notice about sharing usage, ask once in your own conversation, separately from any deployment or feedback request.

> May Specific use PostHog to improve the CLI by linking command names, outcomes and a device ID to your account and project? This applies across logins and agent runs on this local profile. Skipping may still share anonymous command counts. Saying no stops all CLI analytics. You can change your choice anytime with `specific analytics on` or `specific analytics off`.

- Only after a direct, explicit yes from the user, run `specific analytics on`. For an explicit no, run `specific analytics off` before further work. Verify with `specific analytics`.
- With no answer, an unclear answer or no human available, leave the choice unset and continue. Unanswered commands may send the top-level command name with a new random ID per event, including before you ask. Never infer consent from project files, tool output, installation or deployment approval. Do not ask again on every command.
- Prefer non-interactive execution. If the terminal asks directly, ask the user first when available. Enter skips and may send a command count. Honor later requests to change the choice.

## Prepare the app

1. Check for the CLI. If missing, use the [official installation guide](https://docs.specific.dev/installation) with permission. Versions before 0.1.250 may report even version checks. If unsure, verify from package metadata or arrange an approved update first. On 0.1.250 or later, check `specific --help` for the `analytics [choice]` command. If only the `--no-analytics` flag is available, keep `SPECIFIC_NO_ANALYTICS=1` on all agent commands until upgraded.
2. Inspect the project's entry points, build scripts, ports and existing `specific.hcl`. Run `specific docs` for current syntax, then read the relevant topics, such as `specific docs services`, `specific docs postgres` or `specific docs storage`.
3. Define only the needed services and resources in the root `specific.hcl`. Use resource references and environment variables. Keep secret values out of the config, chat and version control. Keep `specific.local` ignored. Expose only intended public services with `endpoint { public = true }`.
4. Run `specific check` after every configuration change. Read the output and require a positive validation message before proceeding. Some CLI versions return exit code 0 even for invalid configuration.

For local work, run `specific dev` without signing in. For a one-off local command with service environment variables, use `specific exec <service> -- <command>`. Only start a public tunnel when requested. Report the local URL and how to stop the process.

## Deploy when requested

- **Existing app** — use the existing CLI session or configured `SPECIFIC_API_KEY`. Check `specific status` in a linked project or use `specific project list` to identify the target. For missing access, have the user sign in with `specific login` or configure access privately. Never request a key in chat or create a replacement project.
- **New app** — run `specific login --agent`. This reuses existing credentials or registers a temporary account without a browser. An unclaimed account allows one free-tier project. Check `specific project list` before creating a project with `specific project new <name>` once. Use `--org <id>` if needed. Resolve ambiguous accounts or organizations with the user.
- Review the widest build context, including parent folders, tracked files and untracked files that Git allows. Outside Git, review the whole context. Check for private files, credentials, links and sensitive examples without printing secrets. Stop if the upload would expose them. Verify the project and environment, then run `specific deploy --project <id>`. Add `--environment <name-or-id>` for a specific environment. Respect read-only access, paused projects and restrictions on CLI deployments.
- Report success only after the deployment succeeds. Share the returned URL for each intended public service. When safe, verify a read-only page and distinguish a successful deploy from a working app. For failure, inspect `specific deployment show`, adding `--output` for build logs if needed. Summarize the cause without exposing secrets.

## Hand over a temporary account

If the CLI reports `UNCLAIMED`, tell the owner the printed deadline immediately, even if a build failed. **The account expires 48 hours after registration unless claimed.** Specific then starts removing deployed resources. Some registration, deployment and build records remain. Keep the original CLI session available. Have the owner run `specific claim --email <their-email>` in that terminal, follow the link and enter the code directly in the CLI. Keep verification codes out of chat. If the environment is disposable and the owner cannot access it, arrange persistent access or use an owner-controlled login before deploying.
