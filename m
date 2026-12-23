From: "SINGH-RAJVEER" <SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixbox: init at 0.5.5
Date: Wed, 23 Dec 2026 03:49:55 +0000
Message-ID: <606263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606263
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223034955.8nNjWq2jQgEEyncp4qCrhqNmn3uUI3qX5PvSBCkn8Bc@z>

[NixBox v0.5.5](https://github.com/SINGH-RAJVEER/nixbox/releases/tag/v0.5.5)

[Previous review](https://github.com/NixOS/nixpkgs/pull/556671) · [NUR listing](https://nur.nix-community.org/repos/rajveer/)

- `nur.repos.rajveer.nixbox` (GUI)
- `nur.repos.rajveer.nixbox-tui` (TUI)
- `nur.repos.rajveer.nixbox-cli` (CLI)

## Nixpkgs packages

- `nixbox` → `nixbox-gui`
- `nixbox-tui` → `nixbox`
- `nixbox-cli` → `nixbox-cli`, `nb`

## Things done

- [x] `nix-build -A nixbox-tui` (`x86_64-linux`, 59 tests passed)
- [x] `nixbox --help` and `nixbox --version`
- [x] End-to-end NixOS rebuild from the TUI
- [x] Contributor self-review
- [x] `nix-build -A nixbox` (`x86_64-linux`, 36 tests passed)
- [x] `nix-build -A nixbox-cli` (`x86_64-linux`, 33 tests passed)
- [x] `nixbox-gui --software-rendering` (Xvfb, NixBox window opened)
- [x] `nixbox-cli` and `nb` help and version checks
- [x] `nixpkgs-vet`
- [ ] Contributor self-review of the GUI and CLI package recipes

Automation disclosure: package recipe, build verification, and draft checklist prepared with Codex (gpt-6.3-Astra).

GUI and CLI recipes and verification: Codex (gpt-6.2-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606263
base-commit: 43c2179c498c936670d476c0de23e63d54593fbf
