From: "SINGH-RAJVEER" <SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixbox-tui: init at 0.5.5
Date: Wed, 23 Dec 2026 03:49:55 +0000
Message-ID: <606263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606263
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223034955.fayM_HnZ95VBh7ve_q-dDb6dYfmqhkoeqb0lZWxGFpg@z>

[NixBox v0.5.5](https://github.com/SINGH-RAJVEER/nixbox/releases/tag/v0.5.5)

[Previous review](https://github.com/NixOS/nixpkgs/pull/556671) · [NUR listing](https://nur.nix-community.org/repos/rajveer/)

- `nur.repos.rajveer.nixbox` (GUI)
- `nur.repos.rajveer.nixbox-tui` (TUI)
- `nur.repos.rajveer.nixbox-cli` (CLI)

## Things done

- [x] `nix-build -A nixbox-tui` (`x86_64-linux`, 59 tests passed)
- [x] `nixbox --help` and `nixbox --version`
- [x] End-to-end NixOS rebuild from the TUI
- [x] Contributor self-review

Automation disclosure: package recipe, build verification, and draft checklist prepared with Codex (gpt-6.3-Astra).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606263
base-commit: 43c2179c498c936670d476c0de23e63d54593fbf
