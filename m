From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] QGIS and GRASS fixes
Date: Fri, 13 Apr 2018 22:19:19 +0000
Message-ID: <38916.c381274149@nixpkgs.nixlore.dev>
In-Reply-To: <38916@nixpkgs.nixlore.dev>
References: <38916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38916#issuecomment-381274149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38916&attempt_id=b78ff4ef-8c1b-4534-9030-5caa10e47dd8)

Attempted: grass, qgis

Partial log (click to expand)
```
               ^~~~
/build/hdf-4.2.13/hdf/src/hfile.h:606:15: error: unknown type name 'int32'
     HDFLIBAPI int32 HCPread
               ^~~~~
/build/hdf-4.2.13/hdf/src/dfimcomp.c:83:9: error: unknown type name 'VOID'
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/bj7rrq4w4sdb2as9gc6wcnr60050ds9d-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pa1ra1i5spfp8cjy27hjchravzvjiwjd-grass-7.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/by53i75bkqxy24ayg6ggl1lz4zlxgci7-qgis-2.18.17.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/by53i75bkqxy24ayg6ggl1lz4zlxgci7-qgis-2.18.17.drv', '/nix/store/pa1ra1i5spfp8cjy27hjchravzvjiwjd-grass-7.2.2.drv' failed
```
