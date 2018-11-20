From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Tue, 20 Nov 2018 12:46:38 +0000
Message-ID: <49994.c440261147@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-440261147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49994&attempt_id=088e5626-d9b7-4771-a4ab-bd2d1507d442)

Attempted: suitesparse

Partial log (click to expand)
```
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/libldl.2.2.6.dylib: fixing dylib
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/libmetis.dylib: fixing dylib
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/librbio.2.2.6.dylib: fixing dylib
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/libspqr.2.0.8.dylib: fixing dylib
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/libsuitesparse.dylib: fixing dylib
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/libsuitesparseconfig.5.3.0.dylib: fixing dylib
/nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib/libumfpack.5.7.7.dylib: fixing dylib
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0/lib
patching script interpreter paths in /nix/store/rpy2fxqjx1p9znl02qs8zjr982a6icl0-suitesparse-5.3.0
```
