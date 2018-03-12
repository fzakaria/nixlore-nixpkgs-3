From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: fix darwin build
Date: Mon, 12 Mar 2018 18:06:10 +0000
Message-ID: <36833.c372408157@nixpkgs.nixlore.dev>
In-Reply-To: <36833@nixpkgs.nixlore.dev>
References: <36833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36833#issuecomment-372408157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36833&attempt_id=c3de6616-79d3-4742-be5d-3443475439f2)

Attempted: petsc

Partial log (click to expand)
```
../configure: line 451: can't create lib/Makefile: nonexistent directory
../configure: line 452: can't create lib/Makefile: nonexistent directory
../configure: line 453: can't create lib/Makefile: nonexistent directory
../configure: line 509: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/rvpmm1jmqi7j1w3a073511plvlbl4fw7-stdenv/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/mvv5j085g35z6yv9wki6r9s572sqqf49-atlas-3.10.2.drv' failed with exit code 1
cannot build derivation '/nix/store/r6dallw1w3w1g73aw6pj2v8rzq88xnmb-liblapack-3.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z3dwxm5li1z8b2476sbk1vngbmwdcxpr-petsc-3.8.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z3dwxm5li1z8b2476sbk1vngbmwdcxpr-petsc-3.8.3.drv' failed
```
