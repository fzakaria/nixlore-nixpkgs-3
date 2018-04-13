From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgear: 2017.3.1 -> 2018.1.1
Date: Fri, 13 Apr 2018 08:15:40 +0000
Message-ID: <38891.c381060375@nixpkgs.nixlore.dev>
In-Reply-To: <38891@nixpkgs.nixlore.dev>
References: <38891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38891#issuecomment-381060375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38891&attempt_id=da8d040a-2d1f-4b8a-9bf6-d56f720c66b2)

Attempted: simgear

Partial log (click to expand)
```
                ^~~~~
                int
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
building of '/nix/store/2cckfzwyxm9jfkx2an9xyx7f790kmvy7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fikg89s4phgsdy6n3rj5fbkgbfyry5nm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bj7rrq4w4sdb2as9gc6wcnr60050ds9d-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sz7cph7sv8iv7kmyb5036imnkk8qlmmv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3c8vbgd4cwmyy851lzycwgi1wxldsl2i-openscenegraph-3.4.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bisrmfa70f44kiidscqbcbrrdj0sah5b-simgear-2018.1.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bisrmfa70f44kiidscqbcbrrdj0sah5b-simgear-2018.1.1.drv' failed
```
