From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: 2.1.6 -> 2.1.8, extend workaround to include musl
Date: Mon, 26 Mar 2018 19:16:26 +0000
Message-ID: <37810.c376280091@nixpkgs.nixlore.dev>
In-Reply-To: <37810@nixpkgs.nixlore.dev>
References: <37810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37810#issuecomment-376280091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37810&attempt_id=3a6bf14e-54b2-40c5-ac41-5988a6494cfa)

Attempted: udisks, udisks2

Partial log (click to expand)
```
cannot build derivation '/nix/store/qhvbgqsd5fwg5zaixs23xql4fii0pbx4-harfbuzz-1.7.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qdm1l89x8h25l1fhpnqrrv839wf3c9rf-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7q2g5knrmi6yl467gw86b19j54cvmq5h-harfbuzz-icu-1.7.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/21w8czgnbbm2w5svjxq4wz0yq4sb560h-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/40202xlw5fg5gkdhv412w9pkmw8mrgmy-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2pz5r7s1h25cnz1afk38y1677wvscrsb-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k872qraibfg1arxk6z6805f2b2avgv94-gtk-doc-1.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kfjkmx62phg8khdrqjwh86l4c4akxanp-polkit-0.113.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lc26lk7wws9g1gc5ws2dfb48n5f95hkz-udisks-2.1.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/lc26lk7wws9g1gc5ws2dfb48n5f95hkz-udisks-2.1.8.drv' failed
```
