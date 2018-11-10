From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-qt-dbus-factory: 1.0.4 -> 1.0.5
Date: Sat, 10 Nov 2018 09:29:25 +0000
Message-ID: <50148.c437570885@nixpkgs.nixlore.dev>
In-Reply-To: <50148@nixpkgs.nixlore.dev>
References: <50148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50148#issuecomment-437570885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50148&attempt_id=34f70ab2-a030-4a1e-b895-c74e1be579d5)

Attempted: deepin.dde-qt-dbus-factory

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1185cjgzmzfbkij4dgka8g6ij7v01p01-dde-qt-dbus-factory-1.0.5
shrinking /nix/store/1185cjgzmzfbkij4dgka8g6ij7v01p01-dde-qt-dbus-factory-1.0.5/lib/libdframeworkdbus.so.2.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1185cjgzmzfbkij4dgka8g6ij7v01p01-dde-qt-dbus-factory-1.0.5/lib
patching script interpreter paths in /nix/store/1185cjgzmzfbkij4dgka8g6ij7v01p01-dde-qt-dbus-factory-1.0.5
checking for references to /build in /nix/store/1185cjgzmzfbkij4dgka8g6ij7v01p01-dde-qt-dbus-factory-1.0.5...
postPatchMkspecs
/nix/store/1185cjgzmzfbkij4dgka8g6ij7v01p01-dde-qt-dbus-factory-1.0.5
```
