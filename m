From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.8 -> 1.5.9
Date: Sat, 31 Mar 2018 13:46:14 +0000
Message-ID: <38211.c377694196@nixpkgs.nixlore.dev>
In-Reply-To: <38211@nixpkgs.nixlore.dev>
References: <38211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38211#issuecomment-377694196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38211&attempt_id=ea839610-952a-4000-8236-301daf0f9c56)

Attempted: libevdev

Partial log (click to expand)
```
shrinking /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/bin/libevdev-tweak-device
shrinking /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/bin/mouse-dpi-tool
shrinking /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/bin/touchpad-edge-detector
shrinking /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/lib/libevdev.so.2.1.21
gzipping man pages under /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/lib  /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9/bin
patching script interpreter paths in /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9
checking for references to /build in /nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9...
/nix/store/qb7aji3l5jymkgpmk9rmd395z2r1hpv8-libevdev-1.5.9
```
