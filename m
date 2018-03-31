From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.8 -> 1.5.9
Date: Sat, 31 Mar 2018 12:10:11 +0000
Message-ID: <38211.c377688641@nixpkgs.nixlore.dev>
In-Reply-To: <38211@nixpkgs.nixlore.dev>
References: <38211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38211#issuecomment-377688641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38211&attempt_id=dba7f90a-05c9-4b87-9330-01f992f4a275)

Attempted: libevdev

Partial log (click to expand)
```
shrinking /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/bin/libevdev-tweak-device
shrinking /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/bin/mouse-dpi-tool
shrinking /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/bin/touchpad-edge-detector
shrinking /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/lib/libevdev.so.2.1.21
gzipping man pages under /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/lib  /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9/bin
patching script interpreter paths in /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9
checking for references to /build in /nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9...
/nix/store/srbplr75i46pf7mqk682j1ylbmrgc0ja-libevdev-1.5.9
```
