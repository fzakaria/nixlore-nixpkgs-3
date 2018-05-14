From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.4 -> 2.3.0
Date: Mon, 14 May 2018 12:15:12 +0000
Message-ID: <40493.c388795912@nixpkgs.nixlore.dev>
In-Reply-To: <40493@nixpkgs.nixlore.dev>
References: <40493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40493#issuecomment-388795912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40493&attempt_id=c8e6a279-a03c-44fa-a822-6d23c179eebe)

Attempted: gdal

Partial log (click to expand)
```
               ^~~~
/build/hdf-4.2.13/hdf/src/hfile.h:491:15: error: unknown type name 'int32'
     HDFLIBAPI int32 HDget_special_info
               ^~~~~
/build/hdf-4.2.13/hdf/src/tbbt.h:219:36: error: unknown type name 'VOIDP'
                 (TBBT_TREE * tree, VOIDP key, TBBT_NODE ** pp);
                                    ^~~~~
building of '/nix/store/4fd2fv1lzqnkxhp2gx9mwc70iacygh1z-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/36lsg9j46x21i92xdvqv3q32hm4g88gg-gdal-2.3.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/36lsg9j46x21i92xdvqv3q32hm4g88gg-gdal-2.3.0.drv' failed
```
