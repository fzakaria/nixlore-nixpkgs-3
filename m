From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pudb: 2016.2 -> 2018.1
Date: Wed, 24 Oct 2018 09:12:17 +0000
Message-ID: <48975.c432578420@nixpkgs.nixlore.dev>
In-Reply-To: <48975@nixpkgs.nixlore.dev>
References: <48975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48975#issuecomment-432578420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48975&attempt_id=cc4bf380-98c3-4d00-924b-f1035d0b5727)

Attempted: python36Packages.pudb

Partial log (click to expand)
```
Successfully installed pudb-2018.1
/build/pudb-2018.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1/lib  /nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1/bin
patching script interpreter paths in /nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1
checking for references to /build in /nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1...
wrapping `/nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1/bin/pudb3'...
/nix/store/vxv0ca37ar2s8pgccc6j691zyaixscdv-python3.6-pudb-2018.1
```
