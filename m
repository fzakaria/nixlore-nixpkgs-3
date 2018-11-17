From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sat, 17 Nov 2018 23:25:25 +0000
Message-ID: <50527.c439655155@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439655155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=ce1e60e3-fa09-4206-b416-67c7670b1faf)

Attempted: glib, ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/nhnja8qs96wdi7rcs9ry4ngz64bcg08r-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/a65ml2k3yv1rxjs4i6qdnfpbc3g3syy1-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/51ypy2bdwxw87ck5vz4sn4zj6vdly0v7-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/08lmrn8y8x55gr99dkilmmqn3r93a040-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/a8zcr6j44s9fw3l6n6nilfx4i1yaas8d-asciidoc-8.6.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hzdz4rg2fsacfc02iv6n9j72fpx40bcn-glib-2.56.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cckwidc5lap1xkmgcdj826pa7bhfgcgq-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p6hxvdaw0vkkjyfpb0p5ynhz91krgy0x-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/iv06k5yi180jk4d07l5qsvi9c7q75fhr-ninja-1.8.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/hzdz4rg2fsacfc02iv6n9j72fpx40bcn-glib-2.56.0.drv', '/nix/store/iv06k5yi180jk4d07l5qsvi9c7q75fhr-ninja-1.8.2.drv' failed
```
