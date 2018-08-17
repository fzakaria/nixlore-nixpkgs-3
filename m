From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.600.0 -> 9.100.5
Date: Fri, 17 Aug 2018 14:17:57 +0000
Message-ID: <45266.c413880487@nixpkgs.nixlore.dev>
In-Reply-To: <45266@nixpkgs.nixlore.dev>
References: <45266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45266#issuecomment-413880487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45266&attempt_id=ff87e2d5-1f7a-4d58-8203-22d2d3430ac7)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/lib/libarmadillo.dylib
-- Installing: /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloLibraryDepends.cmake
-- Installing: /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloLibraryDepends-release.cmake
-- Installing: /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/lib/pkgconfig/armadillo.pc
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5/lib
patching script interpreter paths in /nix/store/79l5imvxxsrck82dglb12jnl01rjy4ng-armadillo-9.100.5
```
