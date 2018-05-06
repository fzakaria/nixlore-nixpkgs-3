From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.4.1 -> 3.8.0
Date: Sun, 06 May 2018 19:47:13 +0000
Message-ID: <40041.c386908040@nixpkgs.nixlore.dev>
In-Reply-To: <40041@nixpkgs.nixlore.dev>
References: <40041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40041#issuecomment-386908040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40041&attempt_id=9559a194-0291-49e6-9a33-b3c3777357d9)

Attempted: liblapack

Partial log (click to expand)
```
../configure: line 482: can't create lib/Makefile: nonexistent directory
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/8sd7p53snnl8iszbif15mkax2mivj424-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/2dl1byn6jnf62x1z8d3c0as4yy9368kl-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/45fkv134fv6cd12by9iz1bfy0js8pclg-liblapack-3.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/45fkv134fv6cd12by9iz1bfy0js8pclg-liblapack-3.8.0.drv' failed
```
