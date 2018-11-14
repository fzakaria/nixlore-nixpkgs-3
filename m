From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fallout fixes from #50293
Date: Wed, 14 Nov 2018 21:06:59 +0000
Message-ID: <50363.c438818828@nixpkgs.nixlore.dev>
In-Reply-To: <50363@nixpkgs.nixlore.dev>
References: <50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50363#issuecomment-438818828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50363&attempt_id=7cf53dd8-2265-4419-b4f1-c19fef00c0fc)

Attempted: dxx-rebirth, glib, mapnik, xboxdrv

Partial log (click to expand)
```
scons: done building targets.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hsgr6q6m2a55alp2ahwf7lrajn4njvkz-dxx-rebirth-0.59.100
shrinking /nix/store/hsgr6q6m2a55alp2ahwf7lrajn4njvkz-dxx-rebirth-0.59.100/bin/d1x-rebirth
shrinking /nix/store/hsgr6q6m2a55alp2ahwf7lrajn4njvkz-dxx-rebirth-0.59.100/bin/d2x-rebirth
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsgr6q6m2a55alp2ahwf7lrajn4njvkz-dxx-rebirth-0.59.100/bin
patching script interpreter paths in /nix/store/hsgr6q6m2a55alp2ahwf7lrajn4njvkz-dxx-rebirth-0.59.100
checking for references to /build in /nix/store/hsgr6q6m2a55alp2ahwf7lrajn4njvkz-dxx-rebirth-0.59.100...
error: build of '/nix/store/mgdggdqpgh7891g1zi5fhm12ywq08k0h-mapnik-3.0.21.drv' failed
```
