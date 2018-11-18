From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.beaker: 1.8.0 -> 1.10.0
Date: Sun, 18 Nov 2018 01:09:28 +0000
Message-ID: <50537.c439659650@nixpkgs.nixlore.dev>
In-Reply-To: <50537@nixpkgs.nixlore.dev>
References: <50537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50537#issuecomment-439659650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50537&attempt_id=f3a1165f-030e-4003-8d97-07b3ae8bf468)

Attempted: python36Packages.beaker, python36Packages.pyramid_beaker

The following builds were skipped because they don't evaluate on x86_64-darwin: pyload, python27Packages.beaker, python27Packages.pyramid_beaker

Partial log (click to expand)
```
beaker.container: DEBUG: opening dbm file /private/tmp/nix-build-python3.6-Beaker-1.10.0.drv-0/tmpsqgs_itw/db/container_dbm/a/a9/a94a8fe5ccb19ba61c4c0873d391e987982fbbd3.dbm
--------------------- >> end captured logging << ---------------------

----------------------------------------------------------------------
Ran 151 tests in 150.769s

FAILED (errors=1)
builder for '/nix/store/13xw6aks2gfy8gjjjsann7nqsjscgka2-python3.6-Beaker-1.10.0.drv' failed with exit code 1
cannot build derivation '/nix/store/sfca29h2553r5md9i9hjw6fhvxsy0qmq-python3.6-pyramid_beaker-0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/13xw6aks2gfy8gjjjsann7nqsjscgka2-python3.6-Beaker-1.10.0.drv', '/nix/store/sfca29h2553r5md9i9hjw6fhvxsy0qmq-python3.6-pyramid_beaker-0.8.drv' failed
```
