From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cython: 0.20.1 -> 0.22.1
Date: Sun, 12 Jul 2015 13:38:47 +0000
Message-ID: <8773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8773
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built with `nix-env -f . -iA pkgs.python34Packages.cython`
`nox-review wip` would fail because tarball of old version of blink wasn't available anymore.  (see 2c31cb1c36cc )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8773
base-commit: cd492865d6e6b5aeaa243263af73fdddd4a6e3fd
