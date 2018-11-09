From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libimagequant: 2.12.1 -> 2.12.2
Date: Fri, 09 Nov 2018 21:53:03 +0000
Message-ID: <50073.c437506617@nixpkgs.nixlore.dev>
In-Reply-To: <50073@nixpkgs.nixlore.dev>
References: <50073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50073#issuecomment-437506617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50073&attempt_id=6fddd26c-d114-475b-9b5a-3914624c2ca3)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 imagequant.pc /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2/include/libimagequant.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2
shrinking /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2/lib/libimagequant.so.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2/lib
patching script interpreter paths in /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2
checking for references to /build in /nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2...
/nix/store/5gw90qkxspbdgjw841gvyhnm0hjs2grk-libimagequant-2.12.2
```
