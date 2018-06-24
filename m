From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.4.0 -> 3.4.1
Date: Sun, 24 Jun 2018 07:14:06 +0000
Message-ID: <42499.c399735007@nixpkgs.nixlore.dev>
In-Reply-To: <42499@nixpkgs.nixlore.dev>
References: <42499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42499#issuecomment-399735007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42499&attempt_id=51fa241b-33e6-4f00-b128-6e51d3ab6063)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 625 files (updated 625)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l8x8x6f70wf9pwa6ygwadwpa71xcr8if-gzdoom-3.4.1
shrinking /nix/store/l8x8x6f70wf9pwa6ygwadwpa71xcr8if-gzdoom-3.4.1/lib/gzdoom/gzdoom
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8x8x6f70wf9pwa6ygwadwpa71xcr8if-gzdoom-3.4.1/lib  /nix/store/l8x8x6f70wf9pwa6ygwadwpa71xcr8if-gzdoom-3.4.1/bin
patching script interpreter paths in /nix/store/l8x8x6f70wf9pwa6ygwadwpa71xcr8if-gzdoom-3.4.1
checking for references to /build in /nix/store/l8x8x6f70wf9pwa6ygwadwpa71xcr8if-gzdoom-3.4.1...
```
