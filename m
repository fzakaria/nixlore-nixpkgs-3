From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.1 -> 2.2.3
Date: Tue, 19 Dec 2017 18:16:56 +0000
Message-ID: <32801.r84542208@nixpkgs.nixlore.dev>
In-Reply-To: <32801@nixpkgs.nixlore.dev>
References: <32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32801#pullrequestreview-84542208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
cannot build derivation '/nix/store/z1z39hy0ywjc5zw2r5l5p63x7y1kzj31-cmake-3.9.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yhd4jqk50l7dacj642cxchiw6ql9dvic-hdf-4.2.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kjihpi34j8r2rndqxanjvlx7rhbzh7nj-llvm-5.0.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fgr648a7drrx5rqvpx7rh0vqzlzfmdfj-mariadb-client-10.1.28.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dn9xzavra3vpglxwabf882xcfxivi12j-openjpeg-2.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jrpgh7058rk18llx03vh0jx4kv8yy4hy-mesa-noglu-17.2.7.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/6c95adk3rq25f75np4jp3kas636bc6n9-cairo-1.14.10.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/iyzqw6vgl5r7dmm2qah7sy5dnjaih29x-poppler-glib-0.56.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3n1d8v09w437g1dk1064dpmfhqxr07ym-gdal-2.2.3.drv': 18 dependencies couldn't be built
error: build of '/nix/store/3n1d8v09w437g1dk1064dpmfhqxr07ym-gdal-2.2.3.drv' failed
```
