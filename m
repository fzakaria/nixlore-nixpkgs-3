From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add Cocoa support for macOS
Date: Mon, 16 Jul 2018 03:54:29 +0000
Message-ID: <43598.c405144044@nixpkgs.nixlore.dev>
In-Reply-To: <43598@nixpkgs.nixlore.dev>
References: <43598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43598#issuecomment-405144044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43598&attempt_id=eaf64cae-e402-4f6e-89cb-fcc9cce2eab8)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2
shrinking /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2/bin/.mpv-wrapped
shrinking /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2/lib/libmpv.so.1.26.0
gzipping man pages under /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2/lib  /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2/bin
patching script interpreter paths in /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2
checking for references to /build in /nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2...
/nix/store/1vx2q2fmxxs89c8h2a3i0fjsvgrp6s4f-mpv-0.28.2
```
