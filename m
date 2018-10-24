From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 16:15:44 +0000
Message-ID: <49021.c432724733@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432724733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=15532873-b730-40d9-b459-9f05d6df147d)

Attempted: python3Packages.fiona, python3Packages.geopandas, python2Packages.fiona, python3Packages.geopandas

Partial log (click to expand)
```
#define Py_XDECREF(op) do { if ((op) == NULL) ; else Py_DECREF(op); } while (0)
                                        ^
/nix/store/l928iaj0m48lfb7dib6h7p22d50l566x-clang-wrapper-5.0.2/resource-root/include/stddef.h:100:18: note: expanded from macro 'NULL'
#    define NULL __null
                 ^
building of '/nix/store/mh76vp0g5c1x7h7llfnv7f86f43r7czc-gdal-2.3.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/cgapnqxkgsam36fnlx6v9zs2a3k04za4-python2.7-Fiona-1.8a2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/732v56qasgn959c3lgkzd02xqfk8gv32-python3.6-Fiona-1.8a2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5haymjmnwldvwgvxmaqn1m0z639r1gh9-python3.6-geopandas-0.4.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/5haymjmnwldvwgvxmaqn1m0z639r1gh9-python3.6-geopandas-0.4.0.drv', '/nix/store/732v56qasgn959c3lgkzd02xqfk8gv32-python3.6-Fiona-1.8a2.drv', '/nix/store/cgapnqxkgsam36fnlx6v9zs2a3k04za4-python2.7-Fiona-1.8a2.drv' failed
```
