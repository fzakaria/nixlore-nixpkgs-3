From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Tue, 21 Aug 2018 22:32:29 +0000
Message-ID: <45446.c414842967@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#issuecomment-414842967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45446&attempt_id=59673482-8ce3-41e9-bc4e-e15da01fb62a)

Attempted: LAStools, spdlib

Partial log (click to expand)
```
                int
/build/hdf-4.2.14/hdf/src/hdatainfo.h:50:46: error: unknown type name 'int32'; did you mean 'int'?
   (int32 vsid, int32 findex, intn attrindex, int32 *offset, int32 *length);
                                              ^~~~~
                                              int
/build/hdf-4.2.14/hdf/src/hfile.h:644:41: error: unknown type name 'int32'; did you mean 'int'?
building of '/nix/store/ygd6cxz0r7pqd0xab301d2rn20mf06lq-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/b75sp0v9g1azna8044knkf3x12p93w6h-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zp6kxv03pji788sk96p4z28kl3i2jkdk-spdlib-3.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zp6kxv03pji788sk96p4z28kl3i2jkdk-spdlib-3.3.0.drv' failed
```
