From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Tue, 16 Oct 2018 22:48:31 +0000
Message-ID: <48589.c430428018@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-430428018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48589&attempt_id=4201a4ed-592b-43d3-9b2a-23e7eb448820)

Attempted: python27Packages.moinmoin

Partial log (click to expand)
```
running build_ext
2018-10-16 22:48:29,405 INFO MoinMoin.log:151 using logging configuration read from built-in fallback in MoinMoin.log module
2018-10-16 22:48:29,405 INFO MoinMoin.log:157 Running MoinMoin 1.9.10 release code from /build/moin-1.9.10/MoinMoin

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
pytestcachePhase
/nix/store/hhcr947q89dz0bhkmpyz1ydb06792s7i-python2.7-moinmoin-1.9.10
```
