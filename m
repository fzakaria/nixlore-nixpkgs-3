From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: update hash missed in update to 0.43.0
Date: Mon, 30 Apr 2018 19:33:43 +0000
Message-ID: <39738.c385504705@nixpkgs.nixlore.dev>
In-Reply-To: <39738@nixpkgs.nixlore.dev>
References: <39738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39738#issuecomment-385504705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39738&attempt_id=88bbc7fb-e30e-4e27-9b92-b004af4a01cf)

Attempted: openmw

Partial log (click to expand)
```
     HDFLIBAPI int32 HDset_special_info
               ^~~~~
/build/hdf-4.2.13/hdf/src/hfile.h:373:7: error: unknown type name 'int32'
       int32       ndims;        /* number of dimensions */
       ^~~~~
building of '/nix/store/vxx55h1irp1icrmd7phdv096mafjyv5q-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/1fxf0j3b26zmggncmkw7jqkv4rwvaalh-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7dgg6w8c7fazpcasfiyr8aljgb9ln8dc-openscenegraph-3.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxcwwlavajng7691vgbpmyqzzqv7wypa-openmw-0.43.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gxcwwlavajng7691vgbpmyqzzqv7wypa-openmw-0.43.0.drv' failed
```
