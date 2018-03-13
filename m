From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 11:34:08 +0000
Message-ID: <36902.c372635154@nixpkgs.nixlore.dev>
In-Reply-To: <36902@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#issuecomment-372635154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36902&attempt_id=cb80a88d-0615-4413-a720-829a3bc9f3d6)

Attempted: grass, qgis

Partial log (click to expand)
```
                  ^~~~~
                  int
/build/hdf-4.2.12/hdf/src/tbbt.h:289:11: error: unknown type name 'VOID'
 HDFLIBAPI VOID        tbbtfree
           ^~~~
building of '/nix/store/6bmyb5w02zcghk85w67qb6v9wm1pambi-hdf-4.2.12.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4b809mcnfnhvilnm6rcm6zlw6bzcky20-gdal-2.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6qr0r6pfmsvn8xacnvkhi946r4cl6p4w-grass-7.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gbji5bk9lrfmnrzn3349i17i0axxfinr-qgis-2.18.16.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6qr0r6pfmsvn8xacnvkhi946r4cl6p4w-grass-7.2.2.drv', '/nix/store/gbji5bk9lrfmnrzn3349i17i0axxfinr-qgis-2.18.16.drv' failed
```
