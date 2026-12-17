# AI Coding Workflow 5.41.0 for Greedy

**An independent, unofficial adaptation of [AI Coding Workflow](https://github.com/philippe-ths/ai-coding-workflow) for Greedy and other Git-based development projects.**

This distribution packages the **unmodified upstream installation components** at commit [`0ce1d319`](https://github.com/philippe-ths/ai-coding-workflow/tree/0ce1d319a63a68ba772a0afc53cabb6e13f0fd88), together with separate setup helpers and documentation for a portable local hub. It is not affiliated with or endorsed by the upstream author or Greedy. **The Greedy application, AI models, and external services are not included.**

## What is included

- [Installation and usage guide](./akv-user-guide.md) — project-independent, detailed guide (Russian).
- [Offline installation bundle](./AKV-5.41.0-Greedy-Hub.zip) — upstream 5.41.0 source files and separate adaptation helpers.
- [SHA-256 checksum](./AKV-5.41.0-Greedy-Hub.zip.sha256) for verifying the ZIP.
- [License preservation helper](./akv-license.sh) — copies the upstream MIT license to a target project without replacing that project's own license.
- [Third-party notices](./THIRD_PARTY_NOTICES.md) and [original upstream MIT license](./LICENSE-AI-CODING-WORKFLOW.txt).

## Quick start (offline bundle)

Requirements: Git, Bash, and `jq`. On Windows, use Git Bash.

1. Download the ZIP and its matching `.sha256` file from this repository.
2. Check the archive: `sha256sum -c AKV-5.41.0-Greedy-Hub.zip.sha256`.
3. Extract the archive and open a terminal in the folder containing `prepare.sh`.
4. Prepare an independent local installation source and install it into the **root of your own Git project**:

```bash
ROOT="$HOME/akv-hub"
HUB="$ROOT/aiw-5.41.0"
mkdir -p "$ROOT"
bash prepare.sh offline "$HUB"
TARGET="$(git -C /path/to/your/project rev-parse --show-toplevel)"
bash ./akv-license.sh "$HUB" "$TARGET"
bash "$HUB/scripts/install.sh" --target "$TARGET" --tool codex
```

The `codex` argument is the **upstream installer's profile name** used for `AGENTS.md` and `.agents/skills/`; it does not install or require the Codex application. Adapt the project path, inspect existing hooks and configuration first, and follow the [full guide](./akv-user-guide.md) for installing from GitHub, preserving existing project rules, configuring Greedy workers, running validation, and creating local Git repositories.

The ZIP creates a local Git-tracked source because the upstream installer relies on `git ls-files`. Offline use of GitHub Issues, Pull Requests, and Projects is not provided by a local Git repository; those features require GitHub or another separately configured service.

## Version and integrity

- Upstream: **AI Coding Workflow 5.41.0**, pinned commit `0ce1d319a63a68ba772a0afc53cabb6e13f0fd88`.
- Adaptation package: **v5.41.0-greedy.1**.
- ZIP SHA-256: `e8a5f3e1e2069ab12b4b3e177221c176f87e1b4bc9f39a82a2f09de5deac8eb9`.
- Distribution history starts in this repository; no development history, branches, issues, or internal materials from the source project have been imported.

## Licensing and attribution

The upstream AI Coding Workflow files are provided under the MIT license: **Copyright (c) 2026 philippe-ths**. Retain the copyright and permission notice in redistributed copies or substantial portions. See [LICENSE-AI-CODING-WORKFLOW.txt](./LICENSE-AI-CODING-WORKFLOW.txt) and [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md).

The separate adaptation materials do not claim affiliation with Greedy or transfer ownership of the original project. Terms for Greedy, models, and external services are separate.

## Safety and verification

Review the files and scripts before installation, especially if your project already has `AGENTS.md`, Git hooks, or local policies. Run your own project tests after installation. A passing policy-validation result does **not** by itself establish that the application's tests ran. Do not publish private project data or credentials in logs or Git history.

**Source:** [philippe-ths/ai-coding-workflow](https://github.com/philippe-ths/ai-coding-workflow/tree/0ce1d319a63a68ba772a0afc53cabb6e13f0fd88).
