From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxterminal: switch to using GTK3
Date: Sun, 25 Feb 2018 10:08:51 +0000
Message-ID: <35531.c368297543@nixpkgs.nixlore.dev>
In-Reply-To: <35531@nixpkgs.nixlore.dev>
References: <35531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35531#issuecomment-368297543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35531&attempt_id=7028c7f2-b98a-48a7-9bfa-b1986287eee6)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1
shrinking /nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1/bin/lxterminal
gzipping man pages under /nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1/bin
patching script interpreter paths in /nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1
checking for references to /build in /nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1...
/nix/store/4xfxysinfp5ayrhxw4v5rj3zwy6s77hl-lxterminal-0.3.1
```
