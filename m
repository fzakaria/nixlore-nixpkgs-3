From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgit2: bump for bug fixes as well as security fixes
Date: Tue, 30 Oct 2018 22:52:38 +0000
Message-ID: <49494.c434498899@nixpkgs.nixlore.dev>
In-Reply-To: <49494@nixpkgs.nixlore.dev>
References: <49494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49494#issuecomment-434498899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49494&attempt_id=2b47d3d2-008f-435e-9f39-ba12d517b1c8)

Attempted: libgit2

Partial log (click to expand)
```
-- Installing: /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8/include/git2/annotated_commit.h
-- Installing: /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8
shrinking /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8/lib/libgit2.so.0.26.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8/lib
patching script interpreter paths in /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8
checking for references to /build in /nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8...
/nix/store/2anbzff822a1vbyybidbycd9jrl2293v-libgit2-0.26.8
```
