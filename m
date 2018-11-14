From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fallout fixes from #50293
Date: Wed, 14 Nov 2018 21:29:22 +0000
Message-ID: <50363.c438825389@nixpkgs.nixlore.dev>
In-Reply-To: <50363@nixpkgs.nixlore.dev>
References: <50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50363#issuecomment-438825389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50363&attempt_id=f51ad742-43e6-45b4-b174-9ef0c6ae9393)

Attempted: glib, mapnik

The following builds were skipped because they don't evaluate on x86_64-darwin: dxx-rebirth, xboxdrv

Partial log (click to expand)
```
Install file: "fonts/dejavu-fonts-ttf-2.37/ttf/DejaVuSerifCondensed.ttf" as "/nix/store/0s792hfw5ps162qvsp3qlghyb0680lfb-mapnik-3.0.21/lib/mapnik/fonts/DejaVuSerifCondensed.ttf"
scons: done building targets.
glibPreFixupPhase
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0s792hfw5ps162qvsp3qlghyb0680lfb-mapnik-3.0.21/lib  /nix/store/0s792hfw5ps162qvsp3qlghyb0680lfb-mapnik-3.0.21/bin
patching script interpreter paths in /nix/store/0s792hfw5ps162qvsp3qlghyb0680lfb-mapnik-3.0.21
/nix/store/0s792hfw5ps162qvsp3qlghyb0680lfb-mapnik-3.0.21/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/bash"
/nix/store/plmkbq21375lm53pxpfvmhlbvfqk5awh-glib-2.56.0-bin
/nix/store/0s792hfw5ps162qvsp3qlghyb0680lfb-mapnik-3.0.21
```
