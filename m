From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.500.1 -> 8.600.0
Date: Thu, 05 Jul 2018 00:35:44 +0000
Message-ID: <43059.c402576433@nixpkgs.nixlore.dev>
In-Reply-To: <43059@nixpkgs.nixlore.dev>
References: <43059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43059#issuecomment-402576433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43059&attempt_id=efadf13d-7b1c-412f-96f5-318f31077f0d)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/lib/libarmadillo.dylib
-- Installing: /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/share/Armadillo/CMake/ArmadilloLibraryDepends.cmake
-- Installing: /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/share/Armadillo/CMake/ArmadilloLibraryDepends-release.cmake
-- Installing: /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/lib/pkgconfig/armadillo.pc
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0/lib
patching script interpreter paths in /nix/store/ym99m954x8x6kqckq02vijfxma41wnqx-armadillo-8.600.0
```
