From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.0 -> 0.8.1
Date: Tue, 02 Oct 2018 11:03:21 +0000
Message-ID: <47651.c426233438@nixpkgs.nixlore.dev>
In-Reply-To: <47651@nixpkgs.nixlore.dev>
References: <47651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47651#issuecomment-426233438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47651&attempt_id=c2402b4d-0665-43fa-b58e-c052c07a2f99)

Attempted: elmPackages.elm-format

Partial log (click to expand)
```
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
tasty-quickcheck >=0.9.2 && <0.10
builder for '/nix/store/6vxc5l62ppnmrdyrsdwc8g00f517sh53-elm-format-0.8.1.drv' failed with exit code 1
error: build of '/nix/store/6vxc5l62ppnmrdyrsdwc8g00f517sh53-elm-format-0.8.1.drv' failed
```
