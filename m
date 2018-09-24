From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] xfitter: init at 2.0.0
Date: Mon, 24 Sep 2018 19:05:00 +0000
Message-ID: <47291.c424088855@nixpkgs.nixlore.dev>
In-Reply-To: <47291@nixpkgs.nixlore.dev>
References: <47291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47291#issuecomment-424088855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47291&attempt_id=aa8b1322-a181-465b-a7d5-9b691dfe7269)

Attempted: apfel, apfelgrid, applgrid, hoppet, mela, qcdnum, root5, xfitter

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gsl-1.16/eigen'
make[1]: *** [Makefile:912: check-am] Error 2
make[1]: Leaving directory '/build/gsl-1.16/eigen'
make: *** [Makefile:955: check-recursive] Error 1
builder for '/nix/store/my4h61hk36s8r7rwj87cf9675d2kgnaw-gsl-1.16.drv' failed with exit code 2
cannot build derivation '/nix/store/jrhbvc95xk7pgsk5r36g192v1bmnckcz-root-5.34.36.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rjg5wj10s2gpi88y7ism7vwfmm5a4g28-applgrid-1.4.70.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sxlpawlx01sc6rgq3fjpa5lhw7vj8nr4-apfelgrid-1.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mi00fsdw1y02d77mfvragxqpywa7y9zd-xfitter-2.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/jrhbvc95xk7pgsk5r36g192v1bmnckcz-root-5.34.36.drv', '/nix/store/mi00fsdw1y02d77mfvragxqpywa7y9zd-xfitter-2.0.0.drv', '/nix/store/rjg5wj10s2gpi88y7ism7vwfmm5a4g28-applgrid-1.4.70.drv', '/nix/store/sxlpawlx01sc6rgq3fjpa5lhw7vj8nr4-apfelgrid-1.0.1.drv', '/nix/store/y2r5m2m0c6b0gw4rvk5cgz370hnm72xw-hoppet-1.2.0.drv' failed
```
