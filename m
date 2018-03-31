From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.8 -> 1.5.9
Date: Sat, 31 Mar 2018 12:09:36 +0000
Message-ID: <38211.c377688603@nixpkgs.nixlore.dev>
In-Reply-To: <38211@nixpkgs.nixlore.dev>
References: <38211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38211#issuecomment-377688603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38211&attempt_id=f9e01a53-e719-464b-8076-fd4f672f3001)

Attempted: libevdev

Partial log (click to expand)
```
shrinking /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/bin/libevdev-tweak-device
shrinking /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/bin/mouse-dpi-tool
shrinking /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/bin/touchpad-edge-detector
shrinking /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/lib/libevdev.so.2.1.21
gzipping man pages under /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/lib  /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9/bin
patching script interpreter paths in /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9
checking for references to /tmp/nix-build-libevdev-1.5.9.drv-0 in /nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9...
/nix/store/sqwg2pbpy19i7vwl45yw966wwh48kg60-libevdev-1.5.9
```
