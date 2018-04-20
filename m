From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable language-puppet again
Date: Fri, 20 Apr 2018 15:41:32 +0000
Message-ID: <39248.c383136988@nixpkgs.nixlore.dev>
In-Reply-To: <39248@nixpkgs.nixlore.dev>
References: <39248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39248#issuecomment-383136988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39248&attempt_id=14ea8159-a3d8-470f-bc8e-4712e5153e08)

Attempted: haskellPackages.language-puppet

Partial log (click to expand)
```
/nix/store/dzl331033g9al5yymhjp85ak849yi21m-servant-client-0.13.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHSservant-client-0.13.0.1-4iACLO8Fm5d7PT430Eu2fq-ghc8.2.2.dylib: fixing dylib
/nix/store/dzl331033g9al5yymhjp85ak849yi21m-servant-client-0.13.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHSservant-client-0.13.0.1-4iACLO8Fm5d7PT430Eu2fq-ghc8.2.2.dylib: fixing dylib
/nix/store/dzl331033g9al5yymhjp85ak849yi21m-servant-client-0.13.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHSservant-client-0.13.0.1-4iACLO8Fm5d7PT430Eu2fq-ghc8.2.2.dylib: fixing dylib
/nix/store/dzl331033g9al5yymhjp85ak849yi21m-servant-client-0.13.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHSservant-client-0.13.0.1-4iACLO8Fm5d7PT430Eu2fq-ghc8.2.2.dylib: fixing dylib
/nix/store/dzl331033g9al5yymhjp85ak849yi21m-servant-client-0.13.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHSservant-client-0.13.0.1-4iACLO8Fm5d7PT430Eu2fq-ghc8.2.2.dylib: fixing dylib
/nix/store/dzl331033g9al5yymhjp85ak849yi21m-servant-client-0.13.0.1/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2/libHSservant-client-0.13.0.1-4iACLO8Fm5d7PT430Eu2fq-ghc8.2.2.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cvah0czyjpad0k7byrvv83nh54phlyig-servant-client-0.13.0.1-doc
cannot build derivation '/nix/store/cpkgdz74w2bbgrw5s4cr0bkjl7bp7cxw-language-puppet-1.3.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cpkgdz74w2bbgrw5s4cr0bkjl7bp7cxw-language-puppet-1.3.17.drv' failed
```
