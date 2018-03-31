From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.2.5 -> 3.3.0
Date: Sat, 31 Mar 2018 16:15:39 +0000
Message-ID: <38235.c377704168@nixpkgs.nixlore.dev>
In-Reply-To: <38235@nixpkgs.nixlore.dev>
References: <38235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38235#issuecomment-377704168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38235&attempt_id=7a1fc65b-f115-423c-ba5e-c14bc03e5f64)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 684 files (updated 684)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pa64kgjr19w675qrz92sfyvgj742pkmz-gzdoom-3.3.0
shrinking /nix/store/pa64kgjr19w675qrz92sfyvgj742pkmz-gzdoom-3.3.0/lib/gzdoom/gzdoom
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pa64kgjr19w675qrz92sfyvgj742pkmz-gzdoom-3.3.0/lib  /nix/store/pa64kgjr19w675qrz92sfyvgj742pkmz-gzdoom-3.3.0/bin
patching script interpreter paths in /nix/store/pa64kgjr19w675qrz92sfyvgj742pkmz-gzdoom-3.3.0
checking for references to /build in /nix/store/pa64kgjr19w675qrz92sfyvgj742pkmz-gzdoom-3.3.0...
```
