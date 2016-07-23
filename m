From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add epub for NixOS manual (second try)
Date: Sat, 23 Jul 2016 14:40:54 +0000
Message-ID: <17205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17205
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

with 27e72d1 I added an epub for the Nixpkgs manual, this PR adds an epub for the NixOS manual.
###### Things done
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux

via `nix-build nixos/release.nix -A manualEpub`
- Tested with Calibre

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17205
base-commit: b56a379fb6537fc4329fbbf1e16eae21bfba2969
