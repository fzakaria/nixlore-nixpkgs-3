From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] monetdb: remove because it's package is dead since 4 years (8020c37)
Date: Mon, 19 Sep 2016 21:13:47 +0000
Message-ID: <18769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18769
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package was commented out 4 years ago, and the source is even older (2009). Looks like there are no users.

Here's the culprit: https://github.com/NixOS/nixpkgs/commit/8020c37f55c3a2a6236ca46cec963f8928f77192

The module was added 2014 (by @geo-kollias), when the pkg was already gone from `all-packages.nix`, so **maybe** there are still users of the module. But if they maintain the package privately, they should do the same for the module.. 

First blood on #18763 (very low hanging fruit :stuck_out_tongue:)
###### Things done
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18769
base-commit: 3a534e8609ebf8e683d3e896380a90c3e222b942
