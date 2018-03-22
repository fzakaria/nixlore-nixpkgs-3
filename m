From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.3 -> 2.2.4
Date: Thu, 22 Mar 2018 17:07:08 +0000
Message-ID: <37630.c375383447@nixpkgs.nixlore.dev>
In-Reply-To: <37630@nixpkgs.nixlore.dev>
References: <37630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37630#issuecomment-375383447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37630&attempt_id=136d2d3d-6919-4abe-b88b-839db2102cf8)

Attempted: gdal

Partial log (click to expand)
```
 int
/build/hdf-4.2.12/hdf/src/hfile.h:322:7: error: unknown type name 'intn'
       intn        special;      /* special element ? */
       ^~~~
/build/hdf-4.2.12/hdf/src/tbbt.h:290:56: error: unknown type name 'VOID'
                 (TBBT_NODE ** root, VOID(*fd) (VOIDP), VOID(*fk) (VOIDP));
                                                        ^~~~
building of '/nix/store/3scmdqgk832hw5qgjkybwjp9ghvn8hi9-hdf-4.2.12.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/8gz3icbiwb32l87l5x0ih76jjwhcgfy9-gdal-2.2.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8gz3icbiwb32l87l5x0ih76jjwhcgfy9-gdal-2.2.4.drv' failed
```
