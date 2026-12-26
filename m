From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dgraph: 25.5.1 -> 25.5.2
Date: Sat, 26 Dec 2026 20:31:37 +0000
Message-ID: <607758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607758
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- dgraph: 25.5.1 -> 25.5.2
- security release fixing CVE-2026-142181 / GHSA-m7xp-v95r-w286
- remove the `knownVulnerabilities` marker

Closes #599312

#### Test plan

- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A dgraph --no-out-link --show-trace --option sandbox false` on aarch64-darwin

Generated with [Devin](https://devin.ai)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607758
base-commit: fcdbf3c658042799106c03580306521fee0f4bb1
