From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapfix: 1.1.2 -> 1.1.3
Date: Wed, 03 Oct 2018 12:16:30 +0000
Message-ID: <47743.c426615511@nixpkgs.nixlore.dev>
In-Reply-To: <47743@nixpkgs.nixlore.dev>
References: <47743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47743#issuecomment-426615511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47743&attempt_id=7943094f-80da-4601-8107-c75046c1a49e)

Attempted: pcapfix

Partial log (click to expand)
```
install -pDm644 pcapfix.1 /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3/share/man/man1/pcapfix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3
shrinking /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3/bin/pcapfix
gzipping man pages under /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3/bin
patching script interpreter paths in /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3
checking for references to /build in /nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3...
/nix/store/y8jb6xzk8mmz7w4p3n4xdvr4yrfa0ivq-pcapfix-1.1.3
```
