From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 0.99.7 -> 0.99.8
Date: Sat, 29 Sep 2018 16:17:25 +0000
Message-ID: <47527.c425656812@nixpkgs.nixlore.dev>
In-Reply-To: <47527@nixpkgs.nixlore.dev>
References: <47527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47527#issuecomment-425656812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47527&attempt_id=4c105cbe-ae2d-4161-aab3-23102df8fb91)

Attempted: upower

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8
shrinking /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/bin/upower
shrinking /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/libexec/upowerd
shrinking /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/lib/libupower-glib.so.3.0.1
gzipping man pages under /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/lib  /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/libexec  /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8/bin
patching script interpreter paths in /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8
checking for references to /build in /nix/store/3jy49h6q8j6z9ypjnmjlb40qv4vss0p8-upower-0.99.8...
```
