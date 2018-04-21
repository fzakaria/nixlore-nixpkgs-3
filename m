From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libLAS: build with LASzip support
Date: Sat, 21 Apr 2018 10:07:04 +0000
Message-ID: <39284.c383282848@nixpkgs.nixlore.dev>
In-Reply-To: <39284@nixpkgs.nixlore.dev>
References: <39284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39284#issuecomment-383282848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39284&attempt_id=88225cdc-2183-43c2-99e6-27d7f7844ee0)

Attempted: libLAS

Partial log (click to expand)
```
   (int32 vgid, intn attrindex, int32 *offset, int32 *length);
    ^~~~~
    int
/build/hdf-4.2.13/hdf/src/tbbt.h:289:11: error: unknown type name 'VOID'
 HDFLIBAPI VOID        tbbtfree
           ^~~~
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/yqwjb71n7criz7fxwhhq1k7bwcdni3wj-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vrfqidnw2jwli71d6qygq5wys4520q3g-libLAS-1.8.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vrfqidnw2jwli71d6qygq5wys4520q3g-libLAS-1.8.1.drv' failed
```
