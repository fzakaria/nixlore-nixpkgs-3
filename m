From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: init at 2018_02_15
Date: Wed, 01 Aug 2018 12:56:43 +0000
Message-ID: <44207.c409565151@nixpkgs.nixlore.dev>
In-Reply-To: <44207@nixpkgs.nixlore.dev>
References: <44207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44207#issuecomment-409565151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44207&attempt_id=34483109-5714-4b3a-8584-1b5a1f381c86)

Attempted: halide

Partial log (click to expand)
```
./CMakeFiles/CMakeOutput.log
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15
shrinking /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15/bin/HalideTraceDump
shrinking /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15/bin/HalideTraceViz
shrinking /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15/lib/libHalide.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15/lib  /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15/bin
patching script interpreter paths in /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15
checking for references to /build in /nix/store/29hbgskkmrgd4vnbj94xd6j2g7qr2r2z-halide-2018.02.15...
```
