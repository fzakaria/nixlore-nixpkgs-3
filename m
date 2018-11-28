From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: multiple fixes
Date: Wed, 28 Nov 2018 13:29:15 +0000
Message-ID: <50720.c442446658@nixpkgs.nixlore.dev>
In-Reply-To: <50720@nixpkgs.nixlore.dev>
References: <50720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50720#issuecomment-442446658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50720&attempt_id=00427695-df06-4231-a0bc-cce088904d50)

Attempted: nlopt

The following builds were skipped because they don't evaluate on aarch64-linux: slic3r-prusa3d

Partial log (click to expand)
```
-- Installing: /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0/share/man/man3/nlopt_minimize_constrained.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0
shrinking /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0/lib/libnlopt.so.0.9.0
gzipping man pages under /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0/lib
patching script interpreter paths in /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0
checking for references to /build in /nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0...
/nix/store/8qb77pvjd65ma7cjxpqcmrfp14ghc6gi-nlopt-2.5.0
```
