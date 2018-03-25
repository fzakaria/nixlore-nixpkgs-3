From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecell-solver: 4.16.0 -> 4.18.0
Date: Sun, 25 Mar 2018 20:37:20 +0000
Message-ID: <37793.c376001437@nixpkgs.nixlore.dev>
In-Reply-To: <37793@nixpkgs.nixlore.dev>
References: <37793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37793#issuecomment-376001437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37793&attempt_id=350c9e88-ad80-4f1e-be09-b968986045d0)

Attempted: freecell-solver

Partial log (click to expand)
```
[ 81%] Built target generate_cmp_digest_tests
[ 81%] Built target docs_pods
[ 81%] Built target man_docs_pods
[ 81%] Linking C shared library libfreecell-solver.so
[ 81%] Linking C static library libfreecell-solver.a
[ 81%] Built target freecell-solver-static
[ 81%] Built target freecell-solver
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/q202gnd0c37cjvl2zmd1sxqddy0qbzhf-freecell-solver-4.18.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/q202gnd0c37cjvl2zmd1sxqddy0qbzhf-freecell-solver-4.18.0.drv' failed
```
