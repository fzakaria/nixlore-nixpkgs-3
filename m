From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Tue, 13 Nov 2018 13:11:00 +0000
Message-ID: <48589.c438260281@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-438260281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48589&attempt_id=9a356aea-0a4c-4a4d-a15e-5a6db89188b9)

Attempted: python27Packages.moinmoin

Partial log (click to expand)
```
running build_ext
2018-11-13 13:10:58,152 INFO MoinMoin.log:151 using logging configuration read from built-in fallback in MoinMoin.log module
2018-11-13 13:10:58,153 INFO MoinMoin.log:157 Running MoinMoin 1.9.10 release code from /build/moin-1.9.10/MoinMoin

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
pytestcachePhase
/nix/store/7p4syhrd3zml1k6izp7j8czpvrwjhrbx-python2.7-moinmoin-1.9.10
```
