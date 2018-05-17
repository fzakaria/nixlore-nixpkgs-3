From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.500.0 -> 8.500.1
Date: Thu, 17 May 2018 19:56:07 +0000
Message-ID: <40700.c389989571@nixpkgs.nixlore.dev>
In-Reply-To: <40700@nixpkgs.nixlore.dev>
References: <40700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40700#issuecomment-389989571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40700&attempt_id=d5a5edc6-f5fd-42e6-9386-f329f65fe5c6)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/lib/libarmadillo.dylib
-- Installing: /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/share/Armadillo/CMake/ArmadilloLibraryDepends.cmake
-- Installing: /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/share/Armadillo/CMake/ArmadilloLibraryDepends-release.cmake
-- Installing: /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/lib/pkgconfig/armadillo.pc
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1/lib
patching script interpreter paths in /nix/store/5gfgb36x22lch94x6lk671rbp9d96fvv-armadillo-8.500.1
```
