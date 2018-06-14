From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.13
Date: Thu, 14 Jun 2018 00:02:09 +0000
Message-ID: <41953.c397125108@nixpkgs.nixlore.dev>
In-Reply-To: <41953@nixpkgs.nixlore.dev>
References: <41953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41953#issuecomment-397125108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41953&attempt_id=1b172ef0-f0d4-428b-b354-516384e8b2a3)

Attempted: dlib

Partial log (click to expand)
```
-- Installing: /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13/lib/cmake/dlib/dlib-release.cmake
-- Installing: /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13/lib/cmake/dlib/dlibConfig.cmake
-- Installing: /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13/lib/cmake/dlib/dlibConfigVersion.cmake
-- Installing: /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13/lib/pkgconfig/dlib-1.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13/lib
patching script interpreter paths in /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13
checking for references to /build in /nix/store/xhxmyz8yybvj3qmf24g1sz3sgxl19g7m-dlib-19.13...
```
