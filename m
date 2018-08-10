From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper-haskell: 0.1.0.2 -> 0.2.1.0
Date: Fri, 10 Aug 2018 17:49:05 +0000
Message-ID: <44874.c412156777@nixpkgs.nixlore.dev>
In-Reply-To: <44874@nixpkgs.nixlore.dev>
References: <44874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44874#issuecomment-412156777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44874&attempt_id=d4d0a158-88b6-4ced-917b-a1eb465dd835)

Attempted: hyper-haskell

Partial log (click to expand)
```
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
aeson >=0.7 && <0.10 || ==0.11.* || >=1.0 && <1.3

builder for '/nix/store/vax81vsz05dd82a2d5aflvmis3fcwpvp-hyper-haskell-server-0.2.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/jxngnrap7ygc3fcx6fdcqf0ggy82bgpb-ghc-8.4.3-with-packages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pa8q21hfl6b7kpp8qb6589s160aghlg2-hyper-haskell-server-with-packages-8.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/alpgz1cdvc8sfq33pziws9j0msm800ds-hyper-haskell-0.2.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/alpgz1cdvc8sfq33pziws9j0msm800ds-hyper-haskell-0.2.1.0.drv' failed
```
