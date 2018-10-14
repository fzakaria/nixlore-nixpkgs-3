From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.4 -> 0.27.5
Date: Sun, 14 Oct 2018 13:37:20 +0000
Message-ID: <48404.c429627121@nixpkgs.nixlore.dev>
In-Reply-To: <48404@nixpkgs.nixlore.dev>
References: <48404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48404#issuecomment-429627121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48404&attempt_id=4ee0f6b8-850c-4575-ba7c-e7b2040588a1)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5/include/git2/types.h
-- Installing: /nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5/include/git2/version.h
-- Installing: /nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5/include/git2/worktree.h
-- Installing: /nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5/include/git2.h
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5/lib
patching script interpreter paths in /nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5
/nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5/lib/libgit2.0.27.5.dylib: fixing dylib
/nix/store/vh7a6khjjvrlrjsn9kicn65d1sd2gr6d-libgit2-0.27.5
```
