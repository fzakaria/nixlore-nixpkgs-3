From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Tue, 17 Jul 2018 12:58:49 +0000
Message-ID: <43612.c405572714@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-405572714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=2c59de94-d54d-4ea8-91a6-01ae081453a7)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2
shrinking /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2/bin/.mpv-wrapped
shrinking /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2/lib/libmpv.so.1.26.0
gzipping man pages under /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2/lib  /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2/bin
patching script interpreter paths in /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2
checking for references to /build in /nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2...
/nix/store/knfx60r4hvp2z22b8hg72v7xchfw6l74-mpv-0.28.2
```
