From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: allow version 1.11 on Darwin
Date: Fri, 17 Aug 2018 00:47:56 +0000
Message-ID: <45162.c413725473@nixpkgs.nixlore.dev>
In-Reply-To: <45162@nixpkgs.nixlore.dev>
References: <45162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45162#issuecomment-413725473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45162&attempt_id=c896a886-5a84-418e-9389-fbd93bdea9fb)

Attempted: gdal

Partial log (click to expand)
```
     VOIDP key                       /* IN: object to add to the list */
     ^~~~~
/build/hdf-4.2.14/hdf/src/tbbt.h:219:36: error: unknown type name 'VOIDP'
                 (TBBT_TREE * tree, VOIDP key, TBBT_NODE ** pp);
                                    ^~~~~
/build/hdf-4.2.14/hdf/src/hchunks.h:206:10: error: unknown type name 'int32'; did you mean 'int'?
          int32 *orig_size  /* OUT: size of non-compressed data */);
building of '/nix/store/nq55f8bi0mrqj4b0gixdw633ycfv606a-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/32hvi7zjxz3wfym22fs7cqqxw1f9rhcn-gdal-2.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/32hvi7zjxz3wfym22fs7cqqxw1f9rhcn-gdal-2.3.1.drv' failed
```
