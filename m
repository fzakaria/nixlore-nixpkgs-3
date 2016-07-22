From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/51] add epub for NixOS manual
Date: Fri, 22 Jul 2016 12:49:16 +0000
Message-ID: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172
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
GitHub: https://github.com/NixOS/nixpkgs/pull/17172
base-commit: 434f9d158bbf3629a653b7d05abef450ea5273d5
