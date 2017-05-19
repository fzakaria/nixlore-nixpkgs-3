From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enable hydra jobs for some of the darwin only packages
Date: Fri, 19 May 2017 20:10:07 +0000
Message-ID: <25930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25930
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes https://github.com/NixOS/nixpkgs/issues/25200.

Maybe there's another/better way to fix this?

Due to the way packagePlatforms and the fact that it's not possible to
access drv.meta of a 'broken' package all of the darwin only packages
are filtered out of the job in release.nix.

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25930
base-commit: b71b7ee62234dbf1863e9595bfeed961e951e491
