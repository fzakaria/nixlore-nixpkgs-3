From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: init at 2018_02_15
Date: Wed, 01 Aug 2018 10:08:47 +0000
Message-ID: <44207.c409524005@nixpkgs.nixlore.dev>
In-Reply-To: <44207@nixpkgs.nixlore.dev>
References: <44207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44207#issuecomment-409524005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44207&attempt_id=92db4713-a0a3-4fa9-95a9-447d69596087)

Attempted: halide

Partial log (click to expand)
```
./CMakeFiles/CMakeOutput.log
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15
shrinking /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15/bin/HalideTraceViz
shrinking /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15/bin/HalideTraceDump
shrinking /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15/lib/libHalide.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15/lib  /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15/bin
patching script interpreter paths in /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15
checking for references to /build in /nix/store/vksf91j43jzdkmxb23gl0li9ww6jb4y5-halide-2018.02.15...
```
