From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.6 -> 4.0.0
Date: Fri, 24 Aug 2018 17:08:22 +0000
Message-ID: <45592.c415821764@nixpkgs.nixlore.dev>
In-Reply-To: <45592@nixpkgs.nixlore.dev>
References: <45592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45592#issuecomment-415821764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45592&attempt_id=6d430e82-db5d-4b16-9964-c5bd5b532884)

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
cannot build derivation '/nix/store/8028m9abqz69aya8dg8frrylh1vv7s2b-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/82pn5hq5dqivycnfhyypx6l93vw48pr9-gmsh-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/82pn5hq5dqivycnfhyypx6l93vw48pr9-gmsh-4.0.0.drv' failed
```
