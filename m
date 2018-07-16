From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add Cocoa support for macOS
Date: Mon, 16 Jul 2018 03:54:19 +0000
Message-ID: <43598.c405144036@nixpkgs.nixlore.dev>
In-Reply-To: <43598@nixpkgs.nixlore.dev>
References: <43598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43598#issuecomment-405144036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43598&attempt_id=7e4e3f72-0d54-4740-bf56-e138651c4832)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2
shrinking /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2/lib/libmpv.so.1.26.0
shrinking /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2/bin/.mpv-wrapped
gzipping man pages under /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2/lib  /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2/bin
patching script interpreter paths in /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2
checking for references to /build in /nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2...
/nix/store/xcp08lyw1j5pghb39y0mwjxds84ls43c-mpv-0.28.2
```
