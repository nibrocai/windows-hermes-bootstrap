# windows-hermes-bootstrap

A tiny Windows-friendly bootstrap repo for installing Hermes Agent from Codex CLI.

Quick start

1. Clone this repo.
2. Open PowerShell in the repo root.
3. Run `Set-ExecutionPolicy -Scope Process Bypass -Force; .\install.ps1`
   or double-click / run `install.cmd` from Command Prompt.
4. When the installer finishes, run `hermes doctor`.
5. Finish setup with `hermes setup`.

What this repo does

- Gives you a one-command Windows entry point for the official Hermes Agent installer.
- Keeps the bootstrap flow simple for Codex CLI users.
- Leaves the real Hermes installation and updates to the official installer.

Notes

- The PowerShell wrapper downloads and runs the official installer from the NousResearch/hermes-agent repository.
- Use Codex CLI from this folder if you want the bootstrap instructions in `CODEx.md`.
