From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.16 -> 2.18.17
Date: Mon, 05 Mar 2018 01:16:32 +0000
Message-ID: <36311.c370283754@nixpkgs.nixlore.dev>
In-Reply-To: <36311@nixpkgs.nixlore.dev>
References: <36311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36311#issuecomment-370283754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36311&attempt_id=475a6822-63b7-454e-ab8e-f3d9577fd9fa)

Partial log (click to expand)
```
               ^~~~~
/build/hdf-4.2.12/hdf/src/hproto.h:1785:18: error: unknown type name 'int32'; did you mean 'int'?
                 (int32 vkey, int32 id);
                  ^~~~~
                  int
/build/hdf-4.2.12/hdf/src/hproto.h:1821:30: error: unknown type name 'uintn'; did you mean 'int'?
building of '/nix/store/6bmyb5w02zcghk85w67qb6v9wm1pambi-hdf-4.2.12.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qv6aig929ids63vai6qdmd5p2gxfgv8c-gdal-2.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w0xy0nz0vgmi5rcrzd28hjcamfk64f4b-qgis-2.18.17.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w0xy0nz0vgmi5rcrzd28hjcamfk64f4b-qgis-2.18.17.drv' failed
```
