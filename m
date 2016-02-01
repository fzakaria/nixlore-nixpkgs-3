From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs: have Hydra build ghcjs packages
Date: Mon, 01 Feb 2016 02:23:26 +0000
Message-ID: <12739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12739
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should have Hydra build the GHCJS package set.

**I'm not entirely sure how `pkgs/top-level/release.nix` works, so I might not have this incantation quite right; confirmation would be appreciated.**

@peti Does this seem reasonable (and work as intended)?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12739
base-commit: c7bbe151024bf04596d2edf4b06a0397c945e6a7
