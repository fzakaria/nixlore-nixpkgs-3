From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protobuf: default to 3.6
Date: Tue, 25 Sep 2018 18:10:50 +0000
Message-ID: <47353.c424445995@nixpkgs.nixlore.dev>
In-Reply-To: <47353@nixpkgs.nixlore.dev>
References: <47353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47353#issuecomment-424445995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47353&attempt_id=f18af993-bc9e-4d5b-aefb-3b3820887f48)

Attempted: pokerth, protobuf

Partial log (click to expand)
```
ln-UNIX stage/lib/libboost_locale.so
gcc.link.dll bin.v2/libs/serialization/build/gcc-7.3.0/release/threading-multi/libboost_wserialization.so.1.55.0
common.copy stage/lib/libboost_wserialization.so.1.55.0
ln-UNIX stage/lib/libboost_wserialization.so
...failed updating 3 targets...
...skipped 6 targets...
...updated 556 targets...
builder for '/nix/store/jbi31dss11irrbm3aln9q8q4dnwb8ha5-boost-1.55.0.drv' failed with exit code 1
cannot build derivation '/nix/store/4dpdgi62dxamwkghx2b44kn09z2c72ki-pokerth-1.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4dpdgi62dxamwkghx2b44kn09z2c72ki-pokerth-1.1.1.drv' failed
```
