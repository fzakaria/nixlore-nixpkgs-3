From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmsh: 4.0.2 -> 4.0.4
Date: Sat, 10 Nov 2018 01:56:11 +0000
Message-ID: <50101.c437549052@nixpkgs.nixlore.dev>
In-Reply-To: <50101@nixpkgs.nixlore.dev>
References: <50101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50101#issuecomment-437549052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50101&attempt_id=0a30acd8-d3f1-465b-8c13-a5950bfd485f)

Attempted: gmsh

Partial log (click to expand)
```
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/d9xpfvcvhjkvjcy42667hn4cvwnc2p8q-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/7lgxp8yh1kijjhmisanhj6ajviwm825a-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/kvhq0wdkyxhzyczyyvljwd0lm6k8qz0p-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yk5kjgkphhzf6mir5rafp43gfyvqqzvw-gmsh-4.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yk5kjgkphhzf6mir5rafp43gfyvqqzvw-gmsh-4.0.4.drv' failed
```
