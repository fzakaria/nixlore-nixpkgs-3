From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-qt-dbus-factory: init at 1.0.4
Date: Sat, 01 Sep 2018 11:45:45 +0000
Message-ID: <45900.c417853919@nixpkgs.nixlore.dev>
In-Reply-To: <45900@nixpkgs.nixlore.dev>
References: <45900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45900#issuecomment-417853919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45900&attempt_id=0249b520-9d00-4ce7-b1fa-76c529f1dd03)

Attempted: deepin.dde-qt-dbus-factory

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r5v5wi2ni4hl8gmil2wqqnrxcpqz1s6x-dde-qt-dbus-factory-1.0.4
shrinking /nix/store/r5v5wi2ni4hl8gmil2wqqnrxcpqz1s6x-dde-qt-dbus-factory-1.0.4/lib/libdframeworkdbus.so.2.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5v5wi2ni4hl8gmil2wqqnrxcpqz1s6x-dde-qt-dbus-factory-1.0.4/lib
patching script interpreter paths in /nix/store/r5v5wi2ni4hl8gmil2wqqnrxcpqz1s6x-dde-qt-dbus-factory-1.0.4
checking for references to /build in /nix/store/r5v5wi2ni4hl8gmil2wqqnrxcpqz1s6x-dde-qt-dbus-factory-1.0.4...
postPatchMkspecs
/nix/store/r5v5wi2ni4hl8gmil2wqqnrxcpqz1s6x-dde-qt-dbus-factory-1.0.4
```
