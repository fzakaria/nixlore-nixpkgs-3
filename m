From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgit: 2.6 -> 2.7
Date: Sat, 03 Feb 2018 09:39:12 +0000
Message-ID: <34536.c362793909@nixpkgs.nixlore.dev>
In-Reply-To: <34536@nixpkgs.nixlore.dev>
References: <34536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34536#issuecomment-362793909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34536&attempt_id=8ecef962-8f6b-4601-91d6-9455f4a45159)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w5ll2a1lh639g3jgjc3za46ilhzcl1jr-qgit-2.7
shrinking /nix/store/w5ll2a1lh639g3jgjc3za46ilhzcl1jr-qgit-2.7/bin/qgit
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5ll2a1lh639g3jgjc3za46ilhzcl1jr-qgit-2.7/bin
patching script interpreter paths in /nix/store/w5ll2a1lh639g3jgjc3za46ilhzcl1jr-qgit-2.7
checking for references to /build in /nix/store/w5ll2a1lh639g3jgjc3za46ilhzcl1jr-qgit-2.7...
postPatchMkspecs
/nix/store/w5ll2a1lh639g3jgjc3za46ilhzcl1jr-qgit-2.7
```
