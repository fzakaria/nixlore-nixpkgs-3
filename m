From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Tue, 16 Oct 2018 22:51:05 +0000
Message-ID: <48589.c430428553@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-430428553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48589&attempt_id=db2871a7-097a-4d79-958d-3db6b2a7537e)

Attempted: python27Packages.moinmoin

Partial log (click to expand)
```
writing manifest file 'moin.egg-info/SOURCES.txt'
running build_ext
2018-10-17 01:34:34,474 INFO MoinMoin.log:151 using logging configuration read from built-in fallback in MoinMoin.log module
2018-10-17 01:34:34,474 INFO MoinMoin.log:157 Running MoinMoin 1.9.10 release code from /private/tmp/nix-build-python2.7-moinmoin-1.9.10.drv-0/moin-1.9.10/MoinMoin

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
pytestcachePhase
```
