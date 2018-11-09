From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.5 -> 0.27.7
Date: Fri, 09 Nov 2018 20:38:14 +0000
Message-ID: <50064.c437488088@nixpkgs.nixlore.dev>
In-Reply-To: <50064@nixpkgs.nixlore.dev>
References: <50064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50064#issuecomment-437488088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50064&attempt_id=e7d20c83-6e02-454e-a6c3-0ed63b0458ee)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7/include/git2/types.h
-- Installing: /nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7/include/git2/version.h
-- Installing: /nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7/include/git2/worktree.h
-- Installing: /nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7/include/git2.h
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7/lib
patching script interpreter paths in /nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7
/nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7/lib/libgit2.0.27.7.dylib: fixing dylib
/nix/store/wkd20jh81a7c8cz2c6nd1aqd6iaplpkk-libgit2-0.27.7
```
