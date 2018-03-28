From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: 3.8.3 -> 3.8.4
Date: Wed, 28 Mar 2018 08:10:22 +0000
Message-ID: <37973.c376799673@nixpkgs.nixlore.dev>
In-Reply-To: <37973@nixpkgs.nixlore.dev>
References: <37973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37973#issuecomment-376799673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37973&attempt_id=8ef5280c-1068-446e-95af-41b8097c36c7)

Attempted: petsc

Partial log (click to expand)
```
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/yq16vcdl95kfqjzq23lxhin38i3whlyj-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/sad4nn08fcf5q2zncrypm50fz32rdk89-atlas-3.10.3.drv' failed with exit code 1
cannot build derivation '/nix/store/i0ih1p1jc76vzfgalx606kz7p9qp5qai-liblapack-3.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kfzj9g88ff4yhqvryzv9wp01bz1khiz0-petsc-3.8.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kfzj9g88ff4yhqvryzv9wp01bz1khiz0-petsc-3.8.4.drv' failed
```
