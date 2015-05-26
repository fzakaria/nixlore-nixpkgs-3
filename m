From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fairly complete set of packages for Pure
Date: Tue, 26 May 2015 08:00:01 +0000
Message-ID: <8002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8002
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the set of packages available for [Pure](http://purelang.bitbucket.org/) to be more or less the complete set of "official" packages.  Also, the packages are now available through the `purePackages` attribute and have their own file, instead of being listed in `all-packages.nix`.  I've attempted to mimic the conventions used for other interpreters, so hopefully the rearrange is acceptable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8002
base-commit: a92271f195f1490ca7da2b6ac3e1c6b38975c529
