From: "palkx" <palkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tabularis: 0.30.0 -> 0.38.0
Date: Thu, 24 Dec 2026 16:54:41 +0000
Message-ID: <606974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606974
X-GitHub-Login: palkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224165441.irrVYAv7IJnSYQJuzqAOi1MI-7vqGDPnoI77fi2qAEI@z>

Upgrade tabularis package: 0.30->0.38

[Changelog](https://github.com/TabularisDB/tabularis/blob/v0.38.0/CHANGELOG.md)

## Things done

- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (release executable and Debian bundle)
- [x] Nixpkgs release notes

### Verification

- `tabularis --version` → `tabularis 0.38.0`
- PostgreSQL plugin installation, saved connection migration and restart, and PostgreSQL 18.7 connection smoke test
- Linked-folder Git and MCP tunnel shutdown tests → 17 passed in a local sandbox
- `nixfmt --check` and `git diff --check` → passed
- Full sandboxed Rust suite → pending local rerun
- Tests kept: none

Reviewed with sol-loop: 2 rounds with GPT-6.2 Sol. Verdict: approved.

Assisted-by: OpenAI Codex (gpt-6.2-sol), T3 Code

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606974
base-commit: f475b4c816f988cf8014a36e7a19d9120884cd65
