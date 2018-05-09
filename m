From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 17.3.9 -> 18.0.3
Date: Wed, 09 May 2018 09:14:24 +0000
Message-ID: <40179.c387676440@nixpkgs.nixlore.dev>
In-Reply-To: <40179@nixpkgs.nixlore.dev>
References: <40179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40179#issuecomment-387676440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40179&attempt_id=7cce1fb4-564c-4d87-8fa6-69e01710cdc8)

Attempted: tests.sddm, tests.slim

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g4di5l0h0imkv1nzgr1cyl2w42wy61ka-nixos-test-driver
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4di5l0h0imkv1nzgr1cyl2w42wy61ka-nixos-test-driver/lib  /nix/store/g4di5l0h0imkv1nzgr1cyl2w42wy61ka-nixos-test-driver/bin
patching script interpreter paths in /nix/store/g4di5l0h0imkv1nzgr1cyl2w42wy61ka-nixos-test-driver
/nix/store/g4di5l0h0imkv1nzgr1cyl2w42wy61ka-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/r7kig8xyh0biyfabikx2v81rf411x8ln-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/g4di5l0h0imkv1nzgr1cyl2w42wy61ka-nixos-test-driver...
cannot build derivation '/nix/store/3yrdz1svsjfcv0aj1y2dsrd4sgv80qfz-nixos-test-driver-slim.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xawzg52cyqwjph8h3r1fn979ys2dhbi9-vm-test-run-slim.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xawzg52cyqwjph8h3r1fn979ys2dhbi9-vm-test-run-slim.drv' failed
```
