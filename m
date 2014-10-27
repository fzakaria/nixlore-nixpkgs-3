From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add more hsc3 related packages
Date: Mon, 27 Oct 2014 21:39:56 +0000
Message-ID: <4691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4691
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the following packages to the tree:
- [hsc3Dot](http://rd.slavepianos.org/?t=hsc3-dot)
- [hsc3Process](https://hackage.haskell.org/package/hsc3-process)
- [hsc3Db](http://rd.slavepianos.org/?t=hsc3-db)
- [hsc3Lang](http://rd.slavepianos.org/?t=hsc3-lang)
- [hsc3Server](http://hackage.haskell.org/package/hsc3-server)

It also fixes a package marked broken, hmatrix-special, by adding a dependency to [gsl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gsl/default.nix).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4691
base-commit: 9c064a72dee0ddaa108dfc5e8776b5e5ee681e1e
