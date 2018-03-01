From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Stop forcing hmatrix-gsl to use gsl 1.16 and use gsl 2.4 instead
Date: Thu, 01 Mar 2018 13:49:57 +0000
Message-ID: <36157.c369596899@nixpkgs.nixlore.dev>
In-Reply-To: <36157@nixpkgs.nixlore.dev>
References: <36157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36157#issuecomment-369596899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36157&attempt_id=f6b6e518-0c69-4802-b4da-b909bb7f7ee7)

Partial log (click to expand)
```
shrinking /nix/store/w28kpm461bd5qpqpcvqj11zc24zblavv-hmatrix-gsl-0.18.0.1/lib/ghc-8.2.2/x86_64-linux-ghc-8.2.2/libHShmatrix-gsl-0.18.0.1-HKJMyTMffjr1vvXD2DdboT-ghc8.2.2.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w28kpm461bd5qpqpcvqj11zc24zblavv-hmatrix-gsl-0.18.0.1/lib 
patching script interpreter paths in /nix/store/w28kpm461bd5qpqpcvqj11zc24zblavv-hmatrix-gsl-0.18.0.1
checking for references to /tmp/nix-build-hmatrix-gsl-0.18.0.1.drv-0 in /nix/store/w28kpm461bd5qpqpcvqj11zc24zblavv-hmatrix-gsl-0.18.0.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/k5rlkmvx30hy0frsrxfg7j849va1h38i-hmatrix-gsl-0.18.0.1-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/k5rlkmvx30hy0frsrxfg7j849va1h38i-hmatrix-gsl-0.18.0.1-doc
checking for references to /tmp/nix-build-hmatrix-gsl-0.18.0.1.drv-0 in /nix/store/k5rlkmvx30hy0frsrxfg7j849va1h38i-hmatrix-gsl-0.18.0.1-doc...
/nix/store/w28kpm461bd5qpqpcvqj11zc24zblavv-hmatrix-gsl-0.18.0.1
```
