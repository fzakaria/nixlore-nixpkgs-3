From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Cleanup pkgs/top-level/python-packages.nix
Date: Thu, 31 Aug 2017 14:33:54 +0000
Message-ID: <28793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28793
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is next batch of the series [ #27379 #27497 #27706]

###### Things done
- [X] Tested using sandboxing : [nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested installation :  tested using [this](https://github.com/NixOS/nixpkgs/pull/27379#issuecomment-315525672) scripts
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have no idea why some individual diff of `python-packages.nix` is a mess.
It was fine [totally](https://github.com/NixOS/nixpkgs/pull/28793/files#diff-2afbba83e1b14f9e0c304c769831a0e2)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28793
base-commit: d83cadf84172ef46d76707c2c7408876b0d3372c
