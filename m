From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisoburn: 1.4.8 -> 1.5.0
Date: Wed, 03 Oct 2018 17:28:04 +0000
Message-ID: <47781.c426725111@nixpkgs.nixlore.dev>
In-Reply-To: <47781@nixpkgs.nixlore.dev>
References: <47781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47781#issuecomment-426725111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47781&attempt_id=99d01768-1b58-448d-90d9-8851cdef5162)

Attempted: libisoburn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0
shrinking /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0/bin/xorriso
shrinking /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0/lib/libisoburn.so.1.107.0
gzipping man pages under /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0/lib  /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0/bin
patching script interpreter paths in /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0
checking for references to /build in /nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0...
/nix/store/8w9yv5l5900dmjh9xj9c5hwv9l8k2myr-libisoburn-1.5.0
```
