From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.mxnet: fix build
Date: Tue, 04 Sep 2018 19:20:35 +0000
Message-ID: <46053.c418486879@nixpkgs.nixlore.dev>
In-Reply-To: <46053@nixpkgs.nixlore.dev>
References: <46053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46053#issuecomment-418486879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46053&attempt_id=fb022cf4-82c8-49ae-b907-08222c36fc74)

Attempted: pythonPackages.mxnet

Partial log (click to expand)
```
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/cikyqczmwfpn9jj8bnihwgssf2mnp4hv-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/yxh1q331jvpgkm4r6q7rz0m9ybjwc40b-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cfpdw4cvimmf825qmnm4bh8ww52gb9pr-mxnet-1.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/70v2gvj706ang9izcncw2lk2q3gw9942-python2.7-mxnet-1.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/70v2gvj706ang9izcncw2lk2q3gw9942-python2.7-mxnet-1.2.1.drv' failed
```
