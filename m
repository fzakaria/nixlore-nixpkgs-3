From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.20 -> 2.18.22
Date: Tue, 31 Jul 2018 17:17:27 +0000
Message-ID: <44266.c409299190@nixpkgs.nixlore.dev>
In-Reply-To: <44266@nixpkgs.nixlore.dev>
References: <44266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44266#issuecomment-409299190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44266&attempt_id=c949d4e8-3bf9-45d0-b45e-f3d897b26586)

Attempted: qgis

Partial log (click to expand)
```
/build/hdf-4.2.14/hdf/src/hfile.h:229:7: error: unknown type name 'uint32'
       uint32      minorv;       /* minor version number */
       ^~~~~~
/build/hdf-4.2.14/hdf/src/dfconv.c: At top level:
building of '/nix/store/42sg5w7bkcwqp4dgsxzkipi66sj81xr3-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jb9apsi1awwlxxn8qwwbb7rkr2d6rp8g-gdal-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c1f28s4kxpgw4nc4rk6f5r3w4wmwfcah-libLAS-1.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qqinr94bzk5wndwpgi2g6aya03684422-grass-7.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p5afhxyfz49l5yqkwfsj98qwfzavwvif-qgis-2.18.22.drv': 2 dependencies couldn't be built
error: build of '/nix/store/p5afhxyfz49l5yqkwfsj98qwfzavwvif-qgis-2.18.22.drv' failed
```
