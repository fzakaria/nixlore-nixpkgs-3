From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: fix taffybar on GHC 7.10
Date: Sat, 04 Apr 2015 03:36:31 +0000
Message-ID: <7161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7161
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:
- Updates the versions for the gtk2hs subprojects
- Use HStringTemplate-0.8.3 on GHC 7.10
- ~~Fixes taffybar~~ (the fix landed in 0.4.5, so I'll just wait for hackage-packages.nix to be updated)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7161
base-commit: 4ebc94db5bc2bcc154e1248475ee6b73f944c545
