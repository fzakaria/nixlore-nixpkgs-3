From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.4 -> 0.27.5
Date: Sun, 14 Oct 2018 13:36:32 +0000
Message-ID: <48404.c429627046@nixpkgs.nixlore.dev>
In-Reply-To: <48404@nixpkgs.nixlore.dev>
References: <48404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48404#issuecomment-429627046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48404&attempt_id=86a581a7-7f64-4631-a99c-86f0923a03d5)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5/include/git2/annotated_commit.h
-- Installing: /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5
shrinking /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5/lib/libgit2.so.0.27.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5/lib
patching script interpreter paths in /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5
checking for references to /build in /nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5...
/nix/store/8cdnzm95hmxryijqivpczxgiph7x3cwa-libgit2-0.27.5
```
