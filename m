From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.8 -> 1.12.10
Date: Thu, 09 Aug 2018 01:44:29 +0000
Message-ID: <44789.c411610256@nixpkgs.nixlore.dev>
In-Reply-To: <44789@nixpkgs.nixlore.dev>
References: <44789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44789#issuecomment-411610256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44789&attempt_id=1fdb937e-1735-4315-880d-09203fa65803)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sd6ga62cf4fn73cbfrwg4pwhzqqgr18r-dbus-1.12.10-lib/lib
patching script interpreter paths in /nix/store/sd6ga62cf4fn73cbfrwg4pwhzqqgr18r-dbus-1.12.10-lib
checking for references to /build in /nix/store/sd6ga62cf4fn73cbfrwg4pwhzqqgr18r-dbus-1.12.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/spi4jryj9nqdzm7dkgzaph8rngw02c8y-dbus-1.12.10-doc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/spi4jryj9nqdzm7dkgzaph8rngw02c8y-dbus-1.12.10-doc
checking for references to /build in /nix/store/spi4jryj9nqdzm7dkgzaph8rngw02c8y-dbus-1.12.10-doc...
Moving /nix/store/4r9s0pal2z8gsz2i2ayq0sscpq0ym68h-dbus-1.12.10/bin/dbus-launch to /nix/store/sd6ga62cf4fn73cbfrwg4pwhzqqgr18r-dbus-1.12.10-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/4r9s0pal2z8gsz2i2ayq0sscpq0ym68h-dbus-1.12.10/bin': Directory not empty
/nix/store/4r9s0pal2z8gsz2i2ayq0sscpq0ym68h-dbus-1.12.10
```
