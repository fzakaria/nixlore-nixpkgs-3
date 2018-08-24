From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Fri, 24 Aug 2018 23:48:18 +0000
Message-ID: <45564.c415910100@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415910100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=8e8d335c-3643-4af2-9922-32a6ae744a5b)

Attempted: haskell.packages.ghc822.tensorflow

Partial log (click to expand)
```
installing
Installing library in /nix/store/hc9b1h5vxyxp97m18i1lkbwzzggz2nyi-tensorflow-proto-0.2.0.0/lib/ghc-8.2.2/tensorflow-proto-0.2.0.0
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hc9b1h5vxyxp97m18i1lkbwzzggz2nyi-tensorflow-proto-0.2.0.0/lib
patching script interpreter paths in /nix/store/hc9b1h5vxyxp97m18i1lkbwzzggz2nyi-tensorflow-proto-0.2.0.0
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vkj929pvdq8y3akdydk3fx8r70giggd0-tensorflow-proto-0.2.0.0-doc
cannot build derivation '/nix/store/02pg30564765pbpl9aw53p0ami3585f5-tensorflow-0.2.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/02pg30564765pbpl9aw53p0ami3585f5-tensorflow-0.2.0.0.drv' failed
```
