# Codex CLI bootstrap notes

This repository is a minimal Windows bootstrap for Hermes Agent.

Use it like this from Codex CLI:

1. Clone or open this repository.
2. Run `install.cmd` or `install.ps1` from the repo root.
3. After installation completes, run `hermes doctor`.
4. Then run `hermes setup`.

The PowerShell installer here is only a wrapper around the official Hermes Agent installer hosted in the NousResearch/hermes-agent repository.

Keep this repo focused on bootstrap only; do not add project files unless they are needed for the install flow.
