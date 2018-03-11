From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vxl: fix build by using gcc6
Date: Sun, 11 Mar 2018 18:10:56 +0000
Message-ID: <36817.c372135953@nixpkgs.nixlore.dev>
In-Reply-To: <36817@nixpkgs.nixlore.dev>
References: <36817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36817#issuecomment-372135953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36817&attempt_id=d1a9d4b3-6112-4b32-aea6-7258bfffba5f)

Attempted: vxl

Partial log (click to expand)
```
-- Installing: /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1/share/vxl/cmake/VXLConfig.cmake
-- Installing: /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1/share/vxl/cmake/VXLStandardOptions.cmake
-- Installing: /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1/share/vxl/cmake/UseVXL.cmake
-- Installing: /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1/share/vxl/cmake/UseVGUI.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1/lib
patching script interpreter paths in /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1
checking for references to /build in /nix/store/i0p2nm8fh9l95r1rjn2kirzzzqi44bf3-vxl-1.17.0-nix1...
```
