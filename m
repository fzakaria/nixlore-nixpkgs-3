From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.10.24 -> 1.12.6
Date: Sun, 08 Apr 2018 00:53:55 +0000
Message-ID: <38581.c379510153@nixpkgs.nixlore.dev>
In-Reply-To: <38581@nixpkgs.nixlore.dev>
References: <38581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38581#issuecomment-379510153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38581&attempt_id=2d4d34ee-4442-45f0-aa0d-3c86722ab275)

Attempted: dbus

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wig2b6dyxx5jmffzdz62m1y5cbddhkb1-dbus-1.12.6-lib/lib
patching script interpreter paths in /nix/store/wig2b6dyxx5jmffzdz62m1y5cbddhkb1-dbus-1.12.6-lib
checking for references to /tmp/nix-build-dbus-1.12.6.drv-0 in /nix/store/wig2b6dyxx5jmffzdz62m1y5cbddhkb1-dbus-1.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/llgrh4vfkrm0diwbx1wd3jax8ilqdppd-dbus-1.12.6-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/llgrh4vfkrm0diwbx1wd3jax8ilqdppd-dbus-1.12.6-doc
checking for references to /tmp/nix-build-dbus-1.12.6.drv-0 in /nix/store/llgrh4vfkrm0diwbx1wd3jax8ilqdppd-dbus-1.12.6-doc...
Moving /nix/store/2fb87ah2lsvnzlah1mkdiwsrv8p01yh6-dbus-1.12.6/bin/dbus-launch to /nix/store/wig2b6dyxx5jmffzdz62m1y5cbddhkb1-dbus-1.12.6-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/2fb87ah2lsvnzlah1mkdiwsrv8p01yh6-dbus-1.12.6/bin': Directory not empty
```
