From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.16 -> 2.18.17
Date: Mon, 05 Mar 2018 00:16:22 +0000
Message-ID: <36311.c370278099@nixpkgs.nixlore.dev>
In-Reply-To: <36311@nixpkgs.nixlore.dev>
References: <36311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36311#issuecomment-370278099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36311&attempt_id=d6f2a5f6-bc3c-4d94-b5fb-06923e79b373)

Partial log (click to expand)
```
                 from /build/hdf-4.2.12/hdf/src/hcompi.h:30,
                 from /build/hdf-4.2.12/hdf/src/cnone.c:44:
/build/hdf-4.2.12/hdf/src/bitvect.h:367:25: error: unknown type name 'int32'; did you mean 'int'?
 HDFLIBAPI bv_ptr bv_new(int32 num_bits, uint32 flags);
                         ^~~~~
                         int
building of '/nix/store/6bmyb5w02zcghk85w67qb6v9wm1pambi-hdf-4.2.12.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qv6aig929ids63vai6qdmd5p2gxfgv8c-gdal-2.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w0xy0nz0vgmi5rcrzd28hjcamfk64f4b-qgis-2.18.17.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w0xy0nz0vgmi5rcrzd28hjcamfk64f4b-qgis-2.18.17.drv' failed
```
