From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.5 -> 0.27.7
Date: Fri, 09 Nov 2018 20:39:05 +0000
Message-ID: <50064.c437488306@nixpkgs.nixlore.dev>
In-Reply-To: <50064@nixpkgs.nixlore.dev>
References: <50064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50064#issuecomment-437488306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50064&attempt_id=aa93d2a6-4667-4170-bf9e-33fe798b69cb)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7/include/git2/annotated_commit.h
-- Installing: /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7
shrinking /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7/lib/libgit2.so.0.27.7
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7/lib
patching script interpreter paths in /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7
checking for references to /build in /nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7...
/nix/store/by1p09ifqw2dz2ap6qk64qfcnvfky31d-libgit2-0.27.7
```
