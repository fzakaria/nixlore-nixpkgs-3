From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2 -> 0.4.1
Date: Sat, 28 Jul 2018 16:32:29 +0000
Message-ID: <44084.c408619500@nixpkgs.nixlore.dev>
In-Reply-To: <44084@nixpkgs.nixlore.dev>
References: <44084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44084#issuecomment-408619500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44084&attempt_id=16c2a6b8-2fed-4f64-a46b-1e8aa31dde19)

Attempted: psc-package

Partial log (click to expand)
```
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
either -any, errors -any

builder for '/nix/store/a1lz92f110212a7lfps55hs3mad8xp72-psc-package-0.4.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/a1lz92f110212a7lfps55hs3mad8xp72-psc-package-0.4.1.drv' failed
```
