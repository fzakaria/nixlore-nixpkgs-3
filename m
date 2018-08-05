From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddlib: 0.94i -> 0.94j
Date: Sun, 05 Aug 2018 16:51:57 +0000
Message-ID: <44508.c410532789@nixpkgs.nixlore.dev>
In-Reply-To: <44508@nixpkgs.nixlore.dev>
References: <44508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44508#issuecomment-410532789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44508&attempt_id=6d7fc4c8-d342-44d6-b7eb-b5a6cfebd7bd)

Attempted: sage

Partial log (click to expand)
```
    [774 tests, 475.67 s]
----------------------------------------------------------------------
sage -t --long /nix/store/qxvr1y5pf5v1qlby7zwwmi69y6h28p90-sage-src-8.3/src/doc/en/thematic_tutorials/geometry/polyhedra_tutorial.rst  # 3 doctests failed
----------------------------------------------------------------------
Total time for all tests: 2520.6 seconds
    cpu time: 15799.6 seconds
    cumulative wall time: 18699.6 seconds
builder for '/nix/store/pda5b9wippazqbs67lacc18h2ghk6hp6-sage-8.3.drv' failed with exit code 1
cannot build derivation '/nix/store/85yxas14pkrj4ashsxm9bcxyfp9q9112-sage-wrapper-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/85yxas14pkrj4ashsxm9bcxyfp9q9112-sage-wrapper-8.3.drv' failed
```
