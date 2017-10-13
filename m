From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "desktop-managers: do not leak feh to PATH"
Date: Fri, 13 Oct 2017 08:47:23 +0000
Message-ID: <30385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30385
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#30286

`xcfg.desktopManager.session` in `desktop-managers/default.nix` leads to evaluation error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30385
base-commit: ba6f59ad70d7d4b9c36b7d3f1b6f3b1729379114
