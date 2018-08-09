From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumgizmo: 0.9.14 -> 0.9.15
Date: Thu, 09 Aug 2018 01:17:06 +0000
Message-ID: <44787.c411605856@nixpkgs.nixlore.dev>
In-Reply-To: <44787@nixpkgs.nixlore.dev>
References: <44787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44787#issuecomment-411605856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44787&attempt_id=950b7646-0b93-478b-a20f-8fe5f244a9ba)

Attempted: drumgizmo

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15
shrinking /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15/lib/lv2/drumgizmo.lv2/drumgizmo.so
shrinking /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15/bin/drumgizmo
shrinking /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15/bin/dgreftest
gzipping man pages under /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15/lib  /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15/bin
patching script interpreter paths in /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15
checking for references to /build in /nix/store/xhqzgiikravhdss6d0pnxh72by54lbzv-drumgizmo-0.9.15...
```
