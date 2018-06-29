From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix packages broken by python-dateutil bump
Date: Fri, 29 Jun 2018 18:06:21 +0000
Message-ID: <42782.c401430951@nixpkgs.nixlore.dev>
In-Reply-To: <42782@nixpkgs.nixlore.dev>
References: <42782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42782#issuecomment-401430951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42782&attempt_id=0c80b46e-d10e-4bee-99c0-f902cfe101b7)

Attempted: khal, papis, radicale

Partial log (click to expand)
```
  File "/nix/store/kbbs63q56ws0jch897yjp3cxg3z9c1xy-python3.6-pytest-3.6.2/lib/python3.6/site-packages/_pytest/fixtures.py", line 900, in __call__
    "fixture is being applied more than once to the same function"
ValueError: fixture is being applied more than once to the same function
ERROR: could not load /build/source/tests/conftest.py

builder for '/nix/store/lrvgdgiqcy9irh8l8m1h4062a60k7m9g-python3.6-pytest-httpbin-0.3.0.drv' failed with exit code 4
cannot build derivation '/nix/store/yfn9zfayyyki5b5a4wb22j607pv3bnyn-python3.6-vcrpy-1.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/785ivycqbggcrq1r3i1zcs1ldphbizpm-python3.6-habanero-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w6mf4sj3fw01rxq6bzih0s3s2zrg97yv-papis-0.5.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w6mf4sj3fw01rxq6bzih0s3s2zrg97yv-papis-0.5.3.drv' failed
```
