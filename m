From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecell-solver: 4.16.0 -> 4.18.0
Date: Sun, 25 Mar 2018 20:37:26 +0000
Message-ID: <37793.c376001451@nixpkgs.nixlore.dev>
In-Reply-To: <37793@nixpkgs.nixlore.dev>
References: <37793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37793#issuecomment-376001451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37793&attempt_id=69662332-5d2e-43ff-a9d4-317d739feff5)

Attempted: freecell-solver

Partial log (click to expand)
```
Removing empty /nix/store/2k1bijw5siqikfz55kky0xajnsds3hm4-perl-Inline-C-0.78/share/man/ and (possibly) its parents
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2k1bijw5siqikfz55kky0xajnsds3hm4-perl-Inline-C-0.78/lib
patching script interpreter paths in /nix/store/2k1bijw5siqikfz55kky0xajnsds3hm4-perl-Inline-C-0.78
gzipping man pages under /nix/store/zl38syvbijaklzi4h2x2mv7yi6hzkzh6-perl-Inline-C-0.78-devdoc/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/zl38syvbijaklzi4h2x2mv7yi6hzkzh6-perl-Inline-C-0.78-devdoc
cannot build derivation '/nix/store/wwswd3pmxzv7xfz0imgw2h71m8fb807x-perl-Task-FreecellSolver-Testing-v0.0.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/805j2mr19xb33vi44mdm0z6nq445k8jk-freecell-solver-4.18.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/805j2mr19xb33vi44mdm0z6nq445k8jk-freecell-solver-4.18.0.drv' failed
```
