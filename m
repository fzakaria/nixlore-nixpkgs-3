From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.7 -> 1.5.8
Date: Tue, 27 Feb 2018 13:05:48 +0000
Message-ID: <35762.c368866911@nixpkgs.nixlore.dev>
In-Reply-To: <35762@nixpkgs.nixlore.dev>
References: <35762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35762#issuecomment-368866911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35762&attempt_id=ff20bf0e-7d46-442e-84a3-35c1ab753822)

Partial log (click to expand)
```
shrinking /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/bin/libevdev-tweak-device
shrinking /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/bin/mouse-dpi-tool
shrinking /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/bin/touchpad-edge-detector
shrinking /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/lib/libevdev.so.2.1.20
gzipping man pages under /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/lib  /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8/bin
patching script interpreter paths in /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8
checking for references to /build in /nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8...
/nix/store/4pxls22pr52fgk8y808h3mis7rjdlvza-libevdev-1.5.8
```
