From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [doc] improve "getting the sources" chapter
Date: Sat, 01 Apr 2017 13:36:06 +0000
Message-ID: <24533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24533
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit contains three improvements:
- the default channel used by `nixos-rebuild` is `nixos`, not `nixos-unstable` (am I right?)
- fix an inconsistency between commit hashes in an example
- a bit more info on what changing the links in `~/.nix-defexpr` implies (based on experience)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24533
base-commit: 0a354c9ea55e2736307e279188ac341bc3b8d9e9
