From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sun, 26 Aug 2018 19:05:58 +0000
Message-ID: <45633.c416061170@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#issuecomment-416061170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45633&attempt_id=23c25d1d-5ed3-49dd-8994-a5a2e61e26d7)

Attempted: haskellPackages.hunspell-hs

Partial log (click to expand)
```
dist/doc/html/hunspell-hs/hunspell-hs.txt
installing
Installing library in /nix/store/b5vkz9j0lvd860hh8dihs8zdm3x9wcrl-hunspell-hs-0.1.0.0/lib/ghc-8.4.3/hunspell-hs-0.1.0.0
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5vkz9j0lvd860hh8dihs8zdm3x9wcrl-hunspell-hs-0.1.0.0/lib
patching script interpreter paths in /nix/store/b5vkz9j0lvd860hh8dihs8zdm3x9wcrl-hunspell-hs-0.1.0.0
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bxcibxjydn15pbrxn4c9pqzc4zpfn1br-hunspell-hs-0.1.0.0-doc
/nix/store/b5vkz9j0lvd860hh8dihs8zdm3x9wcrl-hunspell-hs-0.1.0.0
```
