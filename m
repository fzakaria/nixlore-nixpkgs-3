From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2 -> 0.4.1
Date: Sat, 28 Jul 2018 16:33:09 +0000
Message-ID: <44084.c408619537@nixpkgs.nixlore.dev>
In-Reply-To: <44084@nixpkgs.nixlore.dev>
References: <44084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44084#issuecomment-408619537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44084&attempt_id=e78541b2-3315-417d-961c-60581b2d157d)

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

builder for '/nix/store/ky3ldqx8p981jyy909a7bmlpbn861wnv-psc-package-0.4.1.drv' failed with exit code 1
error: build of '/nix/store/ky3ldqx8p981jyy909a7bmlpbn861wnv-psc-package-0.4.1.drv' failed
```
