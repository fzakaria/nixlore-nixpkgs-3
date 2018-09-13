From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Thu, 13 Sep 2018 22:34:27 +0000
Message-ID: <46583.c421173999@nixpkgs.nixlore.dev>
In-Reply-To: <46583@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#issuecomment-421173999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46583&attempt_id=38a96649-f06b-40fd-b520-5ce6e93308c5)

Attempted: quantum-espresso, siesta

The following builds were skipped because they don't evaluate on aarch64-linux: quantum-espresso-mpi

Partial log (click to expand)
```
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/cikyqczmwfpn9jj8bnihwgssf2mnp4hv-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/yxh1q331jvpgkm4r6q7rz0m9ybjwc40b-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b64z8kizj1x1vijffb87pjmaxq7wbai7-quantum-espresso-6.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8z33s85nv6a9mv9ww5ai45skrdm6yyhx-siesta-4.1-b3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8z33s85nv6a9mv9ww5ai45skrdm6yyhx-siesta-4.1-b3.drv', '/nix/store/b64z8kizj1x1vijffb87pjmaxq7wbai7-quantum-espresso-6.3.drv' failed
```
