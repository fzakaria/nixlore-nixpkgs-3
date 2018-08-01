From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] openmw: update hash missed in update to 0.43.0
Date: Wed, 01 Aug 2018 05:06:00 +0000
Message-ID: <44285.c409450601@nixpkgs.nixlore.dev>
In-Reply-To: <44285@nixpkgs.nixlore.dev>
References: <44285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44285#issuecomment-409450601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44285&attempt_id=3238cf6e-9989-430d-a042-2ace8006859b)

Attempted: openmw

Partial log (click to expand)
```
/build/hdf-4.2.12/hdf/src/bitvect.h:375:11: error: unknown type name 'intn'
 HDFLIBAPI intn bv_clear(bv_ptr b, bv_bool value);
           ^~~~
/build/hdf-4.2.12/hdf/src/hfile.h:559:15: error: unknown type name 'int32'
     HDFLIBAPI int32 HXPread
building of '/nix/store/ljqj8pf9p6yf3a4fmcvi24kdla99xawm-hdf-4.2.12.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7fnagf971q7r4i4f4k1hxnky6286nnhp-gdal-2.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3z6psf0kzp4ymxi7vsgxs0183z02c7ny-openscenegraph-3.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/chr33i9f0962ihr9yisbz3s3pc221wxs-openmw-0.43.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/chr33i9f0962ihr9yisbz3s3pc221wxs-openmw-0.43.0.drv' failed
```
