From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.400.0 -> 8.500.0
Date: Tue, 24 Apr 2018 23:24:51 +0000
Message-ID: <39454.c384111362@nixpkgs.nixlore.dev>
In-Reply-To: <39454@nixpkgs.nixlore.dev>
References: <39454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39454#issuecomment-384111362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39454&attempt_id=b0cb014f-77f3-4ce4-a921-3bf36ba70ca0)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0/lib/pkgconfig/armadillo.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0
shrinking /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0/lib/libarmadillo.so.8.500.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0/lib
patching script interpreter paths in /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0
checking for references to /build in /nix/store/wzmya4233bc5imlznp0jyj1csh8jlm7h-armadillo-8.500.0...
```
