From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Fri, 09 Nov 2018 21:03:55 +0000
Message-ID: <50068.c437494549@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-437494549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=4479678f-1b08-47b6-9f55-26d9f187ce2b)

Attempted: libevdev

Partial log (click to expand)
```
shrinking /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/lib/libevdev.so.2.2.0
shrinking /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/bin/libevdev-tweak-device
shrinking /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/bin/touchpad-edge-detector
shrinking /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/bin/mouse-dpi-tool
gzipping man pages under /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/lib  /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0/bin
patching script interpreter paths in /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0
checking for references to /build in /nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0...
/nix/store/b2kzmih74k5vl11v6c3gky1p9j0nwh3d-libevdev-1.6.0
```
