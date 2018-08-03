From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: add nfs and smb support
Date: Fri, 03 Aug 2018 18:54:10 +0000
Message-ID: <43934.c410345068@nixpkgs.nixlore.dev>
In-Reply-To: <43934@nixpkgs.nixlore.dev>
References: <43934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43934#issuecomment-410345068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43934&attempt_id=41975ac8-cd50-4fdf-94d1-0ba61ddde3ac)

Attempted: mpd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20
shrinking /nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20/bin/mpd
gzipping man pages under /nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20/bin 
patching script interpreter paths in /nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20
checking for references to /tmp/nix-build-mpd-0.20.20.drv-0 in /nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20...
/nix/store/bmdhss71qgq39blvy0c7r230fqw40ddd-mpd-0.20.20
```
