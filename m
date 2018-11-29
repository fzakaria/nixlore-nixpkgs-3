From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Thu, 29 Nov 2018 17:58:26 +0000
Message-ID: <51136.c442931839@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442931839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=12a218de-9307-4d2d-ab43-109b1fb69e3c)

Attempted: rustup

Partial log (click to expand)
```
/nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0/bin /build/source
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0
shrinking /nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0/bin/rustup
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0/bin
patching script interpreter paths in /nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0
checking for references to /build in /nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0...
/nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0
```
