From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 02:56:39 +0000
Message-ID: <50382.c438898863@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-438898863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50382&attempt_id=4cae5522-09e8-4d6b-a7da-560abd12c694)

Attempted: python, spruned

Partial log (click to expand)
```
Requirement already satisfied: async-timeout in /nix/store/sl7m1k3j8dg6ii631312mkh6sqqlv0z6-python3.6-async-timeout-3.0.1/lib/python3.6/site-packages (from spruned==0.0.4b4) (3.0.1)
Requirement already satisfied: sqlalchemy==1.2.* in /nix/store/n49llq9lr5lpvj5z1r166g503ymgf138-python3.6-SQLAlchemy-1.2.12/lib/python3.6/site-packages (from spruned==0.0.4b4) (1.2.12)
Requirement already satisfied: aiohttp in /nix/store/ahrhyxcsnll4jqvsw1124nfwsaxsq477-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages (from spruned==0.0.4b4) (3.4.4)
Requirement already satisfied: daemonize in /nix/store/nhlihy6xfd871dbw8i164y9d76d9izx0-python3.6-daemonize-2.4.2/lib/python3.6/site-packages (from spruned==0.0.4b4) (2.4.2)
Requirement already satisfied: pycoin==0.80 in /nix/store/bqwisyinr4hfa5awcw3q3mi5zm9nyz5s-python3.6-pycoin-0.80/lib/python3.6/site-packages (from spruned==0.0.4b4) (0.80)
Collecting plyvel==0.9.0 (from spruned==0.0.4b4)
  Could not find a version that satisfies the requirement plyvel==0.9.0 (from spruned==0.0.4b4) (from versions: )
No matching distribution found for plyvel==0.9.0 (from spruned==0.0.4b4)
builder for '/nix/store/p79hkgzrmyz5qr8brav3h1h0c1aywxx6-spruned-0.0.4b4.drv' failed with exit code 1
error: build of '/nix/store/p79hkgzrmyz5qr8brav3h1h0c1aywxx6-spruned-0.0.4b4.drv' failed
```
