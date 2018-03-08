From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.5 -> 3.0.6
Date: Thu, 08 Mar 2018 19:36:55 +0000
Message-ID: <36553.c371599131@nixpkgs.nixlore.dev>
In-Reply-To: <36553@nixpkgs.nixlore.dev>
References: <36553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36553#issuecomment-371599131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36553&attempt_id=fc958ece-9e96-4308-b73d-3ebce9c9f0d7)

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
cannot build derivation '/nix/store/vb1v0wb84wmrbqqc8sv3na4gi56m4jf2-gmsh-3.0.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vb1v0wb84wmrbqqc8sv3na4gi56m4jf2-gmsh-3.0.6.drv' failed
```
