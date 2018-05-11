From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfml: 2.4.2 -> 2.5.0
Date: Fri, 11 May 2018 07:40:49 +0000
Message-ID: <40324.c388287012@nixpkgs.nixlore.dev>
In-Reply-To: <40324@nixpkgs.nixlore.dev>
References: <40324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40324#issuecomment-388287012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40324&attempt_id=d0f2686d-0474-4f2e-acac-7f4bc2630322)

Attempted: sfml

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0
shrinking /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0/lib/libsfml-audio.so.2.5.0
shrinking /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0/lib/libsfml-graphics.so.2.5.0
shrinking /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0/lib/libsfml-network.so.2.5.0
shrinking /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0/lib/libsfml-window.so.2.5.0
shrinking /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0/lib/libsfml-system.so.2.5.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0/lib
patching script interpreter paths in /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0
checking for references to /build in /nix/store/sarclvf0i843d87rf3xgxhbssnc2cfkg-sfml-2.5.0...
```
