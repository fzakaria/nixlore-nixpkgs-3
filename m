From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: 9 -> 11
Date: Thu, 22 Feb 2018 09:41:15 +0000
Message-ID: <35325.c367623276@nixpkgs.nixlore.dev>
In-Reply-To: <35325@nixpkgs.nixlore.dev>
References: <35325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35325#issuecomment-367623276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35325&attempt_id=0195d710-f8ff-4bcd-bfda-7a8f2e57ffcf)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11
shrinking /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11/bin/dbus-broker-launch
shrinking /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11/bin/dbus-broker
gzipping man pages under /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11/lib  /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11/bin 
patching script interpreter paths in /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11
checking for references to /tmp/nix-build-dbus-broker-11.drv-0 in /nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11...
/nix/store/vp815zjqii2vjn3f7x2q9m3hb0g5hlr4-dbus-broker-11
```
