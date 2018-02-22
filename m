From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python: updates and fixes
Date: Thu, 22 Feb 2018 02:09:27 +0000
Message-ID: <35198.c367543591@nixpkgs.nixlore.dev>
In-Reply-To: <35198@nixpkgs.nixlore.dev>
References: <35198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35198#issuecomment-367543591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35198&attempt_id=88aa5fe1-9ab3-4e82-8d62-ba785fc43e8d)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/3gwyapiz7s2j8f3d0x51kfypabcl34pl-gpsbabel-1.5.4.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/wacsmfj8xhc3ic3axvma0b6421v1d4fq-gtk+-2.24.32.drv’: 18 dependencies couldn't be built
cannot build derivation ‘/nix/store/pb1hbr7ivlgjwqk0cphviqszphr905fa-python2.7-urllib3-1.22.drv’: 13 dependencies couldn't be built
cannot build derivation ‘/nix/store/x5p6hwb3dkk4x0gkfw1dm211lw620d2p-libglade-2.6.4.drv’: 7 dependencies couldn't be built
cannot build derivation ‘/nix/store/yqk3fnbgq6zgn1ww5155b9jr5hq38pb6-python2.7-requests-2.18.4.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/db8ijlh8ymnmg7b9mnbmx990amikrch3-python2.7-Sphinx-1.7.0.drv’: 25 dependencies couldn't be built
cannot build derivation ‘/nix/store/3aa05csxd3w9sksjdl168qj53kbcangn-python2.7-pygtk-2.24.0.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/jqd6q9s9n0g6z7dmg4xbgjwran3r0j3g-python2.7-matplotlib-2.1.2.drv’: 25 dependencies couldn't be built
cannot build derivation ‘/nix/store/anm0yfdx10bvyr1q6qb7m25s9smb8x5r-pytrainer-1.11.0.drv’: 15 dependencies couldn't be built
error: build of ‘/nix/store/anm0yfdx10bvyr1q6qb7m25s9smb8x5r-pytrainer-1.11.0.drv’ failed
```
