From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphinEmuMaster: 2018-07-22 -> 2018-08-17
Date: Sat, 18 Aug 2018 18:34:16 +0000
Message-ID: <45197.c414077945@nixpkgs.nixlore.dev>
In-Reply-To: <45197@nixpkgs.nixlore.dev>
References: <45197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45197#issuecomment-414077945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45197&attempt_id=3d5a1bf6-092c-4a3c-a4b0-04d8f3d8124a)

Attempted: dolphinEmuMaster

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17
shrinking /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17/bin/.dolphin-emu-nogui-wrapped
shrinking /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17/bin/.dolphin-emu-wrapped
gzipping man pages under /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17/lib  /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17/bin
patching script interpreter paths in /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17
checking for references to /build in /nix/store/9xy770r3ilp9pcj5fcja27h5c11apdi4-dolphin-emu-2018-08-17...
postPatchMkspecs
```
