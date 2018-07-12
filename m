From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: 2.3.0 -> 2.4.0
Date: Thu, 12 Jul 2018 07:12:05 +0000
Message-ID: <43389.c404412648@nixpkgs.nixlore.dev>
In-Reply-To: <43389@nixpkgs.nixlore.dev>
References: <43389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43389#issuecomment-404412648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43389&attempt_id=18b3566e-9ea2-41ee-96b7-c47ca382a648)

Attempted: python27Packages.geojson, python36Packages.geojson

Partial log (click to expand)
```
Successfully installed geojson-2.4.0
/build
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/14pzv7502db9qqkgfdzgvm15za67baah-python3.6-geojson-2.4.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14pzv7502db9qqkgfdzgvm15za67baah-python3.6-geojson-2.4.0/lib
patching script interpreter paths in /nix/store/14pzv7502db9qqkgfdzgvm15za67baah-python3.6-geojson-2.4.0
checking for references to /build in /nix/store/14pzv7502db9qqkgfdzgvm15za67baah-python3.6-geojson-2.4.0...
/nix/store/95s60319v0g6myzb3ws0yn7zxz28hl4m-python2.7-geojson-2.4.0
/nix/store/14pzv7502db9qqkgfdzgvm15za67baah-python3.6-geojson-2.4.0
```
