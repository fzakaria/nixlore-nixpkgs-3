From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 0.26.0 -> 0.26.6 (security, fixes)
Date: Sat, 18 Aug 2018 11:44:09 +0000
Message-ID: <45298.c414052288@nixpkgs.nixlore.dev>
In-Reply-To: <45298@nixpkgs.nixlore.dev>
References: <45298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45298#issuecomment-414052288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45298&attempt_id=2c7f3737-f5eb-483e-9221-7db833b95526)

Attempted: libgit2

Partial log (click to expand)
```
-- Installing: /nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6/include/git2/stdint.h
-- Installing: /nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6/include/git2/commit.h
-- Installing: /nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6/include/git2/refdb.h
-- Installing: /nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6/include/git2.h
post-installation fixup
strip is /nix/store/apq9nivzars5hkwfq4pwdwfp89rn3bnl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6/lib
patching script interpreter paths in /nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6
/nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6/lib/libgit2.0.26.6.dylib: fixing dylib
/nix/store/62rb1xjmm51k3imgkxfi45gna7svfn2x-libgit2-0.26.6
```
