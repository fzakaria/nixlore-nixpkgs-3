From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.0.0 -> 4.0.1
Date: Thu, 20 Sep 2018 21:39:48 +0000
Message-ID: <47060.c423342556@nixpkgs.nixlore.dev>
In-Reply-To: <47060@nixpkgs.nixlore.dev>
References: <47060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47060#issuecomment-423342556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47060&attempt_id=71d2ae3c-7eb4-4492-8984-3b98b3f981e7)

Attempted: gmsh

Partial log (click to expand)
```
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/cikyqczmwfpn9jj8bnihwgssf2mnp4hv-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/yxh1q331jvpgkm4r6q7rz0m9ybjwc40b-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wdf186ixp71i9vjaspnyhn703r5a26gl-gmsh-4.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wdf186ixp71i9vjaspnyhn703r5a26gl-gmsh-4.0.1.drv' failed
```
