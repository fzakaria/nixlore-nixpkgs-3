From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: 1.1.0 -> 1.2.1
Date: Tue, 04 Sep 2018 09:06:21 +0000
Message-ID: <46026.c418295467@nixpkgs.nixlore.dev>
In-Reply-To: <46026@nixpkgs.nixlore.dev>
References: <46026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46026#issuecomment-418295467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46026&attempt_id=e44f6cb5-86ee-4729-a590-4c016ff97569)

Attempted: mxnet, python36Packages.mxnet, python27Packages.mxnet

Partial log (click to expand)
```
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/cikyqczmwfpn9jj8bnihwgssf2mnp4hv-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/yxh1q331jvpgkm4r6q7rz0m9ybjwc40b-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6xz8rh782ihmwdmcsspggh0ii0x39gkl-mxnet-1.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2ml20xgpqjdgnx0x57i7v7vha4sc65ih-python2.7-mxnet-1.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dwpwm2p74hxgfiyk50ig52ppr6d8kf0k-python3.6-mxnet-1.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2ml20xgpqjdgnx0x57i7v7vha4sc65ih-python2.7-mxnet-1.2.1.drv', '/nix/store/6xz8rh782ihmwdmcsspggh0ii0x39gkl-mxnet-1.2.1.drv', '/nix/store/dwpwm2p74hxgfiyk50ig52ppr6d8kf0k-python3.6-mxnet-1.2.1.drv' failed
```
