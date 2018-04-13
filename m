From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgear: 2017.3.1 -> 2018.1.1
Date: Fri, 13 Apr 2018 10:40:40 +0000
Message-ID: <38891.c381097272@nixpkgs.nixlore.dev>
In-Reply-To: <38891@nixpkgs.nixlore.dev>
References: <38891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38891#issuecomment-381097272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38891&attempt_id=75d19589-e0bd-4cfa-9bbd-67227d82d223)

Attempted: flightgear

Partial log (click to expand)
```
                                int
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
building of '/nix/store/2cckfzwyxm9jfkx2an9xyx7f790kmvy7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fikg89s4phgsdy6n3rj5fbkgbfyry5nm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bj7rrq4w4sdb2as9gc6wcnr60050ds9d-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sz7cph7sv8iv7kmyb5036imnkk8qlmmv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3c8vbgd4cwmyy851lzycwgi1wxldsl2i-openscenegraph-3.4.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bisrmfa70f44kiidscqbcbrrdj0sah5b-simgear-2018.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qp74axqqk85l8vnm123x3qn1sm2a0pnr-flightgear-2017.3.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qp74axqqk85l8vnm123x3qn1sm2a0pnr-flightgear-2017.3.1.drv' failed
```
