From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.5 -> 0.27.7
Date: Fri, 09 Nov 2018 20:37:47 +0000
Message-ID: <50064.c437487961@nixpkgs.nixlore.dev>
In-Reply-To: <50064@nixpkgs.nixlore.dev>
References: <50064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50064#issuecomment-437487961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50064&attempt_id=935b656b-bca5-4413-bb0a-4d806280574c)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7/include/git2/reset.h
-- Installing: /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7
shrinking /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7/lib/libgit2.so.0.27.7
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7/lib
patching script interpreter paths in /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7
checking for references to /build in /nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7...
/nix/store/2nnvh3c8ma9z2kinwyk0zlqlxswmcdd1-libgit2-0.27.7
```
