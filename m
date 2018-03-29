From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: 2.6.0 -> 2.6.0 [stable backport]
Date: Thu, 29 Mar 2018 23:21:28 +0000
Message-ID: <38085.c377401542@nixpkgs.nixlore.dev>
In-Reply-To: <38085@nixpkgs.nixlore.dev>
References: <38085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38085#issuecomment-377401542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38085&attempt_id=513b3432-0652-4228-86a6-53da4e47ddce)

Attempted: rivet

Partial log (click to expand)
```
make[3]: *** [Makefile:751: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/0p1v7h2cyiz4399nwc39irq2ykap9jsm-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/6vfmx1z5pwny480wcci7q1vzvyprrfkc-rivet-2.6.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6vfmx1z5pwny480wcci7q1vzvyprrfkc-rivet-2.6.0.drv' failed
```
