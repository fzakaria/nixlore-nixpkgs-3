From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.400.0 -> 8.500.0
Date: Tue, 24 Apr 2018 23:26:32 +0000
Message-ID: <39454.c384111660@nixpkgs.nixlore.dev>
In-Reply-To: <39454@nixpkgs.nixlore.dev>
References: <39454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39454#issuecomment-384111660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39454&attempt_id=425394f5-f4d1-48b6-b79f-d6c72aedbe74)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/lib/libarmadillo.dylib
-- Installing: /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/share/Armadillo/CMake/ArmadilloLibraryDepends.cmake
-- Installing: /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/share/Armadillo/CMake/ArmadilloLibraryDepends-release.cmake
-- Installing: /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/lib/pkgconfig/armadillo.pc
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0/lib
patching script interpreter paths in /nix/store/8wxr0snf84fw8swzn6kflgzqqiyn6wvg-armadillo-8.500.0
```
