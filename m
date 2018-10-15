From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cryptonite: fix for aarch64 and re-enable tests
Date: Mon, 15 Oct 2018 21:30:37 +0000
Message-ID: <48485.c430020753@nixpkgs.nixlore.dev>
In-Reply-To: <48485@nixpkgs.nixlore.dev>
References: <48485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48485#issuecomment-430020753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48485&attempt_id=e0e692b3-de8a-4a48-a8a7-77654f60a275)

Attempted: haskellPackages.cryptonite

Partial log (click to expand)
```
Preprocessing test suite 'test-cryptonite' for cryptonite-0.25..
installing
Installing library in /nix/store/45irdmpc50ljvkg8c12as3mrhxksk333-cryptonite-0.25/lib/ghc-8.4.3/x86_64-osx-ghc-8.4.3/cryptonite-0.25-7qwunXemDhaBfXM5ItvYSJ
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/45irdmpc50ljvkg8c12as3mrhxksk333-cryptonite-0.25/lib
patching script interpreter paths in /nix/store/45irdmpc50ljvkg8c12as3mrhxksk333-cryptonite-0.25
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/r934sxg9w5igbpr0kw1axkgg5qbm7pkp-cryptonite-0.25-doc
/nix/store/45irdmpc50ljvkg8c12as3mrhxksk333-cryptonite-0.25
```
