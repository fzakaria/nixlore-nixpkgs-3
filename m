From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: use upstream version convention
Date: Sun, 18 Nov 2018 09:18:28 +0000
Message-ID: <50566.c439678599@nixpkgs.nixlore.dev>
In-Reply-To: <50566@nixpkgs.nixlore.dev>
References: <50566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50566#issuecomment-439678599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50566&attempt_id=eeb3cd4e-8db8-4183-8da4-b86ddef12161)

Attempted: buck

Partial log (click to expand)
```
BUILDING: FINISHED IN 5.7s (100%) 26/26 JOBS, 1 UPDATED, 3.8% CACHE MISS
BUILD SUCCEEDED
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bcy65yn6v3ydjx4ah17j84nq2ml640qg-buck-2017.10.01.01/bin
patching script interpreter paths in /nix/store/bcy65yn6v3ydjx4ah17j84nq2ml640qg-buck-2017.10.01.01
/nix/store/bcy65yn6v3ydjx4ah17j84nq2ml640qg-buck-2017.10.01.01/bin/.buck-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2.7"
/nix/store/bcy65yn6v3ydjx4ah17j84nq2ml640qg-buck-2017.10.01.01/bin/.buckd-wrapped: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/c6mnc84yva1wa85nzjfha6mxfsk6qbg7-python-2.7.15/bin/python2.7"
/nix/store/bcy65yn6v3ydjx4ah17j84nq2ml640qg-buck-2017.10.01.01
```
