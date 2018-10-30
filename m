From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgit2: bump for bug fixes as well as security fixes
Date: Tue, 30 Oct 2018 22:53:44 +0000
Message-ID: <49494.c434499187@nixpkgs.nixlore.dev>
In-Reply-To: <49494@nixpkgs.nixlore.dev>
References: <49494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49494#issuecomment-434499187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49494&attempt_id=acfd1227-064b-47a4-a1f0-0b50374bcac3)

Attempted: libgit2

Partial log (click to expand)
```
-- Installing: /nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8/include/git2/types.h
-- Installing: /nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8/include/git2/version.h
-- Installing: /nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8/include/git2/worktree.h
-- Installing: /nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8/include/git2.h
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8/lib
patching script interpreter paths in /nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8
/nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8/lib/libgit2.0.26.8.dylib: fixing dylib
/nix/store/kdd98pniah9al76n8ak08i391qavcd2p-libgit2-0.26.8
```
