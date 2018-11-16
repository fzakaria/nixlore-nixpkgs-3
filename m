From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Fri, 16 Nov 2018 09:40:19 +0000
Message-ID: <46852.c439337063@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-439337063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=3c8aabe4-44e4-4fb0-91dc-830f65e25608)

Attempted: python3Packages.sqlalchemy, pythonPackages.sqlalchemy

Partial log (click to expand)
```
cannot build derivation '/nix/store/z72an4xsc7zyzfgp6lyzvm5gi5m2v3xg-python3.7-pluggy-0.7.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/v5agbd74ny2w4bzr2hcjnydbdz82l5wd-python3.7-py-1.7.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/2n0lkbygx1hyzdmd8bmyv8b3653brvb3-python3.7-traceback2-1.4.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fzfbn5c5gfmajnsz0b2srhk904ni04yp-python2.7-SQLAlchemy-1.2.13.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/6569jbfv7yxg1vi3850kfsqani8kxrr2-python3.7-unittest2-1.1.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/hw5zgxsgdiq88ca9h0d89qqcxk9a7cwy-python3.7-funcsigs-1.0.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/rd31pdvpk5sp3y18gg8miln00in7r386-python3.7-mock-2.0.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/af82h6c35f2lbqcr07gpr6j7wbkb4f39-python3.7-pytest-3.9.3.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/3d66ny9zw5cznyvmvhg1ksfb4768hcx7-python3.7-SQLAlchemy-1.2.13.drv': 9 dependencies couldn't be built
error: build of '/nix/store/3d66ny9zw5cznyvmvhg1ksfb4768hcx7-python3.7-SQLAlchemy-1.2.13.drv', '/nix/store/fzfbn5c5gfmajnsz0b2srhk904ni04yp-python2.7-SQLAlchemy-1.2.13.drv' failed
```
