From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.13 -> 2.1.14
Date: Sun, 15 Jul 2018 22:48:00 +0000
Message-ID: <43453.c405124170@nixpkgs.nixlore.dev>
In-Reply-To: <43453@nixpkgs.nixlore.dev>
References: <43453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43453#issuecomment-405124170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43453&attempt_id=0faa1887-dbb6-41b6-bece-4d7b10e78b84)

Attempted: samba, neomutt, vlc, afew

The following builds were skipped because they don't evaluate on aarch64-linux: atom, kodi

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3b594zd1qd37xfm7jx7y7xhxassv8hgl-samba-4.7.6-dev/lib
patching script interpreter paths in /nix/store/3b594zd1qd37xfm7jx7y7xhxassv8hgl-samba-4.7.6-dev
checking for references to /build in /nix/store/3b594zd1qd37xfm7jx7y7xhxassv8hgl-samba-4.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hk872r2d2nzrnmmvyhbjynf0a1q8a4cw-samba-4.7.6-man
gzipping man pages under /nix/store/hk872r2d2nzrnmmvyhbjynf0a1q8a4cw-samba-4.7.6-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hk872r2d2nzrnmmvyhbjynf0a1q8a4cw-samba-4.7.6-man
checking for references to /build in /nix/store/hk872r2d2nzrnmmvyhbjynf0a1q8a4cw-samba-4.7.6-man...
cannot build derivation '/nix/store/61pmwzb8q1n5j27dvp4pyvg1vgaynv0d-vlc-3.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/61pmwzb8q1n5j27dvp4pyvg1vgaynv0d-vlc-3.0.3.drv' failed
```
