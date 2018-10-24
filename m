From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 15:47:43 +0000
Message-ID: <49021.c432713747@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432713747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=44f9ae1a-d047-4952-aed7-7c9e7d202e3c)

Attempted: python3Packages.fiona, python3Packages.geopandas, python2Packages.fiona, python2Packages.geopandas

Partial log (click to expand)
```
/nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/collection.py:9: in <module>
    from fiona.ogrext import Iterator, ItemsIterator, KeysIterator
E   ImportError: dlopen(/nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/ogrext.cpython-36m-darwin.so, 2): Symbol not found: _GEOSArea
E     Referenced from: /nix/store/ya67wf8giha4srkyjjp5l35y1chlcy6m-libspatialite-4.3.0a/lib/libspatialite.7.dylib
E     Expected in: flat namespace
E    in /nix/store/ya67wf8giha4srkyjjp5l35y1chlcy6m-libspatialite-4.3.0a/lib/libspatialite.7.dylib
!!!!!!!!!!!!!!!!!!! Interrupted: 16 errors during collection !!!!!!!!!!!!!!!!!!!
=========================== 16 error in 2.45 seconds ===========================
builder for '/nix/store/5haymjmnwldvwgvxmaqn1m0z639r1gh9-python3.6-geopandas-0.4.0.drv' failed with exit code 2
error: build of '/nix/store/5haymjmnwldvwgvxmaqn1m0z639r1gh9-python3.6-geopandas-0.4.0.drv', '/nix/store/dzlwkhkf5dxcsps5bl87lj08nycnv0xb-python2.7-geopandas-0.4.0.drv' failed
```
