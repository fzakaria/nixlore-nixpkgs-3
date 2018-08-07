From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 2.2.0 -> 2.3.2
Date: Tue, 07 Aug 2018 22:36:52 +0000
Message-ID: <44514.c411225100@nixpkgs.nixlore.dev>
In-Reply-To: <44514@nixpkgs.nixlore.dev>
References: <44514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44514#issuecomment-411225100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44514&attempt_id=0ab138b5-ffd5-4cfb-accd-999f065ddc9a)

Attempted: cantata

Partial log (click to expand)
```
cannot build derivation '/nix/store/hp03vzqlrmav340l4bhw0a59cq40qvbq-qtx11extras-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hyw3awsisl0v50pr84f5hpy2f5dldzk9-qtxmlpatterns-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kvk249wsmallnsxxxmc4id9z47lrjmi1-qtdeclarative-5.11.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/crgiwiaka5gslhdvjjc3f0ix1h4ngr9a-qtmultimedia-5.11.1.drv': 3 dependencies couldn't be built
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i0s1i2dk4jcknwcj78pp7lw8sgdq295k-vlc-3.0.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/l5154xclv0sk8dzaklpkx2gzpqcayzhq-cantata-2.3.2.drv': 5 dependencies couldn't be built
error: build of '/nix/store/l5154xclv0sk8dzaklpkx2gzpqcayzhq-cantata-2.3.2.drv' failed
```
