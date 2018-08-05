From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use LLVM 6 with llvm-hs, don't run tests on Darwin.
Date: Sun, 05 Aug 2018 13:59:57 +0000
Message-ID: <44468.c410522106@nixpkgs.nixlore.dev>
In-Reply-To: <44468@nixpkgs.nixlore.dev>
References: <44468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44468#issuecomment-410522106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44468&attempt_id=9298178a-edde-4579-b3c0-5eaa67a35712)

Attempted: haskellPackages.llvm-hs

Partial log (click to expand)
```
dist/doc/html/llvm-hs/llvm-hs.txt
installing
Installing library in /nix/store/2yf3zwwigl63yhx7aprwi421a8183w3j-llvm-hs-6.3.0/lib/ghc-8.4.3/llvm-hs-6.3.0
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yf3zwwigl63yhx7aprwi421a8183w3j-llvm-hs-6.3.0/lib
patching script interpreter paths in /nix/store/2yf3zwwigl63yhx7aprwi421a8183w3j-llvm-hs-6.3.0
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/12niszdnyrbczmh0lzgjyc459waid80d-llvm-hs-6.3.0-doc
/nix/store/2yf3zwwigl63yhx7aprwi421a8183w3j-llvm-hs-6.3.0
```
