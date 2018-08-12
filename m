From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: fix build on Darwin
Date: Sun, 12 Aug 2018 10:27:11 +0000
Message-ID: <44912.c412333330@nixpkgs.nixlore.dev>
In-Reply-To: <44912@nixpkgs.nixlore.dev>
References: <44912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44912#issuecomment-412333330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44912&attempt_id=dde5be37-805f-4d04-b4a8-26c47d03fc19)

Attempted: dcraw

Partial log (click to expand)
```
make: Nothing to be done for 'install'.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0
shrinking /nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0/bin/dcraw
gzipping man pages under /nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0/bin
patching script interpreter paths in /nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0
checking for references to /build in /nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0...
/nix/store/c9vkfs41w69df6qkppk9wjfb5562678r-dcraw-9.28.0
```
