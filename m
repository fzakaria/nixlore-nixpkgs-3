From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.7 -> 1.5.8
Date: Tue, 27 Feb 2018 05:28:09 +0000
Message-ID: <35762.c368752145@nixpkgs.nixlore.dev>
In-Reply-To: <35762@nixpkgs.nixlore.dev>
References: <35762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35762#issuecomment-368752145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35762&attempt_id=b8f81597-0ab4-411f-94b1-d326b9141fbe)

Partial log (click to expand)
```
shrinking /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/bin/libevdev-tweak-device
shrinking /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/bin/mouse-dpi-tool
shrinking /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/bin/touchpad-edge-detector
shrinking /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/lib/libevdev.so.2.1.20
gzipping man pages under /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/lib  /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8/bin
patching script interpreter paths in /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8
checking for references to /build in /nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8...
/nix/store/jip3f3w0irkm2xz80zgnqq3yhga6c74a-libevdev-1.5.8
```
