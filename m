From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell Packages: Use correct version of indexed-list-literals for vector-sized-1.0.0.0
Date: Sat, 21 Apr 2018 06:15:10 +0000
Message-ID: <39265.c383271083@nixpkgs.nixlore.dev>
In-Reply-To: <39265@nixpkgs.nixlore.dev>
References: <39265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39265#issuecomment-383271083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39265&attempt_id=646a0e5b-0343-4ca6-863e-4b624a6bfb1b)

Attempted: haskellPackages.vector-sized_1_0_0_0

Partial log (click to expand)
```
dist/doc/html/vector-sized/vector-sized.txt
installing
Installing library in /nix/store/2n6gxmil3v0j9frhsph9my7r1qfr8bnd-vector-sized-1.0.0.0/lib/ghc-8.2.2/vector-sized-1.0.0.0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2n6gxmil3v0j9frhsph9my7r1qfr8bnd-vector-sized-1.0.0.0/lib
patching script interpreter paths in /nix/store/2n6gxmil3v0j9frhsph9my7r1qfr8bnd-vector-sized-1.0.0.0
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/g4pzvhwcfg5apam8fd5hiv0p3vcz6d8q-vector-sized-1.0.0.0-doc
/nix/store/2n6gxmil3v0j9frhsph9my7r1qfr8bnd-vector-sized-1.0.0.0
```
