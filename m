From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxterminal: 0.3.1 -> 0.3.2
Date: Wed, 03 Oct 2018 15:06:27 +0000
Message-ID: <47766.c426672297@nixpkgs.nixlore.dev>
In-Reply-To: <47766@nixpkgs.nixlore.dev>
References: <47766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47766#issuecomment-426672297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47766&attempt_id=e9f5bf39-13c6-4559-abf8-39502e40114d)

Attempted: lxterminal

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lxterminal-0.3.2'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mn83nshycksd565mb8jz4dzbf3b87qsj-lxterminal-0.3.2
shrinking /nix/store/mn83nshycksd565mb8jz4dzbf3b87qsj-lxterminal-0.3.2/bin/lxterminal
gzipping man pages under /nix/store/mn83nshycksd565mb8jz4dzbf3b87qsj-lxterminal-0.3.2/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mn83nshycksd565mb8jz4dzbf3b87qsj-lxterminal-0.3.2/bin
patching script interpreter paths in /nix/store/mn83nshycksd565mb8jz4dzbf3b87qsj-lxterminal-0.3.2
checking for references to /build in /nix/store/mn83nshycksd565mb8jz4dzbf3b87qsj-lxterminal-0.3.2...
```
