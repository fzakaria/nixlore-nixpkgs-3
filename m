From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Stop forcing hmatrix-gsl to use gsl 1.16 and use gsl 2.4 instead
Date: Thu, 01 Mar 2018 13:49:56 +0000
Message-ID: <36157.c369596896@nixpkgs.nixlore.dev>
In-Reply-To: <36157@nixpkgs.nixlore.dev>
References: <36157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36157#issuecomment-369596896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36157&attempt_id=600d1201-1679-4588-bc54-b195f02687dc)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1/lib
patching script interpreter paths in /nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1
/nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHShmatrix-gsl-0.18.0.1-HKJMyTMffjr1vvXD2DdboT-ghc8.2.2.dylib: fixing dylib
/nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHShmatrix-gsl-0.18.0.1-HKJMyTMffjr1vvXD2DdboT-ghc8.2.2.dylib: fixing dylib
/nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHShmatrix-gsl-0.18.0.1-HKJMyTMffjr1vvXD2DdboT-ghc8.2.2.dylib: fixing dylib
/nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHShmatrix-gsl-0.18.0.1-HKJMyTMffjr1vvXD2DdboT-ghc8.2.2.dylib: fixing dylib
/nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHShmatrix-gsl-0.18.0.1-HKJMyTMffjr1vvXD2DdboT-ghc8.2.2.dylib: fixing dylib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kk09j3k6hny2397irpjfiplgds1wyfq9-hmatrix-gsl-0.18.0.1-doc
/nix/store/3ribfxvwykrcvxnylx207i5rk67mx37q-hmatrix-gsl-0.18.0.1
```
