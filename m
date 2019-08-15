From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/hardened: use graphene-hardened malloc by default"
Date: Thu, 15 Aug 2019 16:51:37 +0000
Message-ID: <66687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66687
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 48ff4f119735dc60c3e2794a71b00757b838d877.

Causes too much breakage to be enabled by default [1] [2].

[1]: https://github.com/NixOS/nixpkgs/issues/61489
[2]: https://github.com/NixOS/nixpkgs/issues/65000

I intend to merge this before the relase freeze, just leaving it here in case a better solution emerges in time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66687
base-commit: 5c8f1366b1e4448c3102c130d511fb03632d995a
