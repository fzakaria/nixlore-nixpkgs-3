From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glbinding: 2.1.4 -> 3.0.2
Date: Sat, 10 Nov 2018 01:23:56 +0000
Message-ID: <50099.c437544700@nixpkgs.nixlore.dev>
In-Reply-To: <50099@nixpkgs.nixlore.dev>
References: <50099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50099#issuecomment-437544700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50099&attempt_id=9e891a4b-92af-4cc9-8a68-2f01439e23c9)

Attempted: glbinding

Partial log (click to expand)
```
-- Installing: /nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/include/glbinding-aux/glbinding-aux_features.h
-- Installing: /nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/cmake/glbinding-aux/glbinding-aux-export.cmake
-- Installing: /nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/cmake/glbinding-aux/glbinding-aux-export-release.cmake
-- Installing: /nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/./glmeta
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/lib
patching script interpreter paths in /nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2
/nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/lib/libglbinding-aux.3.0.2.dylib: fixing dylib
/nix/store/s7kdajr3qgfkgp0iw9wk9c9q2qs8g02s-glbinding-3.0.2/lib/libglbinding.3.0.2.dylib: fixing dylib
```
