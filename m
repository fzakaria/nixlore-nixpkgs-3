From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: 1.9.32 -> 1.9.33
Date: Sat, 10 Nov 2018 09:40:24 +0000
Message-ID: <50150.c437571486@nixpkgs.nixlore.dev>
In-Reply-To: <50150@nixpkgs.nixlore.dev>
References: <50150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50150#issuecomment-437571486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50150&attempt_id=9afbdbf3-bf3d-4632-b5ac-9a1519511455)

Attempted: deepin.deepin-wm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33
shrinking /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33/lib/deepin-wm/plugins/libgala-zoom.so
shrinking /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33/lib/libdeepin-wm.so.0.0.0
shrinking /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33/bin/deepin-wm
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33/lib  /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33/bin
patching script interpreter paths in /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33
checking for references to /build in /nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33...
/nix/store/a5bf7l1k94w4lrwsjc6lcf2380qi6ykf-deepin-wm-1.9.33
```
