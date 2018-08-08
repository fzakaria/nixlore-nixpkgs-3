From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: 4.4.2 -> 4.4.3
Date: Wed, 08 Aug 2018 08:27:11 +0000
Message-ID: <44685.c411328582@nixpkgs.nixlore.dev>
In-Reply-To: <44685@nixpkgs.nixlore.dev>
References: <44685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44685#issuecomment-411328582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44685&attempt_id=9be21f1e-0ca6-4c06-8901-24a202a02daa)

Attempted: rt

Partial log (click to expand)
```
  Failed tests:  2-3
  Non-zero exit status: 2
Files=15, Tests=145, 49 wallclock secs ( 0.36 usr  0.36 sys + 11.27 cusr 28.33 csys = 40.32 CPU)
Result: FAIL
Failed 1/15 test programs. 2/145 subtests failed.
make: *** [Makefile:784: test_dynamic] Error 255
builder for '/nix/store/jmxfppciy30kg4n5qjj36jpgjs3yrvia-perl-Starlet-0.31.drv' failed with exit code 2
cannot build derivation '/nix/store/63js6iivc2v8vc69a029bw6fx7m4bgr7-rt-perl-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kvxx47lkmggjy9dnvgmnll4p3xdbhn81-rt-4.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kvxx47lkmggjy9dnvgmnll4p3xdbhn81-rt-4.4.3.drv' failed
```
