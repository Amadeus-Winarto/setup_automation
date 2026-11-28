# Setup

The following repo contains tools and configs for automation of the setup of a new machine.
It supports Ubuntu (and other Debian-based Linux) and macOS. On macOS, install
[Homebrew](https://brew.sh) first.

## Usage
1. Clone this repo and change directory to the cloned repo:
    ```bash
    git clone git@github.com:Amadeus-Winarto/setup_automation.git
    cd setup_automation
    ```
2. Run dependencies installation:
    ```bash
    ./setup_dependencies.sh
    ```
3. Run the playbook:
    ```bash
    ansible-playbook -K playbook.yml
    ```
    Provide your sudo password when prompted.

## What's included
- [X] SSH Key generation
- [x] Install and configure ZSH and Oh-My-Zsh
- [x] Configure Vim
- [x] Agent config for Claude Code and Codex (see below)

## Agent config

`agents/` holds personal agent instructions and skills shared by Claude Code
and Codex:

- `agents/AGENTS.md` is linked to `~/.codex/AGENTS.md`.
- `agents/CLAUDE.md` is linked to `~/.claude/CLAUDE.md` and imports
  `~/.codex/AGENTS.md`, so both agents follow the same instructions.
- Each folder in `agents/skills/` is linked into `~/.claude/skills/` and
  `~/.codex/skills/`.

The full playbook sets this up. To set up only the agent config, which needs no
sudo, run:

```bash
ansible-playbook agents.yml
```

The files are symlinked, not copied, so edits made through either agent land in
this clone and can be committed. Keep the clone where you ran the playbook;
moving or deleting it breaks the links. Existing files that aren't links are
moved aside to `<name>.bak-<timestamp>` first. Skills already in those folders
that aren't in this repo are left alone.

This repo is public, so don't put anything private in `agents/`.

## What you would need to do manually
- Git and GitHub
    - [ ] Add SSH key to GitHub
    - [ ] Update git config with your name and email
- 
