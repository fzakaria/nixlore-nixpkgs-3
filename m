From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 05:03:36 +0000
Message-ID: <51180.c442707553@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442707553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=23a6303f-2f3d-492f-8967-d06afca8199f)

Attempted: cups, luaPackages.luasocket, ssmtp, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
Total Test time (real) =  11.22 sec

The following tests FAILED:
         45 - djpeg-shared-rgb-islow-icc-cmp (Failed)
Errors while running CTest
make: *** [Makefile:130: test] Error 8
builder for '/nix/store/mkkjxd7x4c001qxz8484hhawgrqmmpkh-libjpeg-turbo-2.0.1.drv' failed with exit code 2
cannot build derivation '/nix/store/pjrd3pqrprqylcf5gpgpz5i15y3bzd2g-libtiff-unstable-2018-11-04.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aj4c91zkxiv9l2zci1g85fnd9p8n0xdg-cups-2.2.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/aj4c91zkxiv9l2zci1g85fnd9p8n0xdg-cups-2.2.6.drv' failed
```
