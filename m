From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.6 -> 4.0.0
Date: Mon, 27 Aug 2018 13:27:28 +0000
Message-ID: <45592.c416226162@nixpkgs.nixlore.dev>
In-Reply-To: <45592@nixpkgs.nixlore.dev>
References: <45592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45592#issuecomment-416226162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45592&attempt_id=e1f1de06-729b-45b2-9256-b01b7de273e9)

Attempted: gmsh

Partial log (click to expand)
```
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/3f8q0yi3w7vrah5pqkr9kxm05skdi22v-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/k29s67dbqkkq2cib5xr09bf3gilq57fs-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6kmnx0cjhjxnqd27lj2rkhrj3vjbsk5q-gmsh-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6kmnx0cjhjxnqd27lj2rkhrj3vjbsk5q-gmsh-4.0.0.drv' failed
```
