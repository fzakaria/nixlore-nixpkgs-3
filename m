From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Tue, 23 Oct 2018 17:57:44 +0000
Message-ID: <48841.c432353709@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841#issuecomment-432353709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48841&attempt_id=49fc8e0f-490b-46fa-a1e9-c5b32304072a)

Attempted: python27Packages.sphinx, python36Packages.sphinx

Partial log (click to expand)
```
cannot build derivation '/nix/store/i6sbfswm19h6wvyyl41jamrl1cysmvf2-python3.6-html5lib-1.0.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/96ya78dfkn54q9g4ya7n3fy7gmbr0w9p-python3.6-hypothesis-3.66.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/qznpfb8hvzrwxypiqhza886rf5rq388c-python2.7-Sphinx-1.8.1.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/5k63r6mmxz2xixdh4z8cqaskbaxnrncb-python3.6-chardet-3.0.4.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/bdk8y1vdj65cicyy02s2lll54as6fbyk-python3.6-cryptography-2.3.1.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/8j00vv1dgf5fr9asj9g9p6zqg107796n-python3.6-pyOpenSSL-18.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/3k509vpzh6a33lh79har285rxsaf7a4b-python3.6-urllib3-1.23.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/va0wc8pry32ib5bhjjypbxf1d6kscwi1-python3.6-requests-2.19.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/byfjk01ggdr6i3gsh7pd77gfr9bz93xc-python3.6-Sphinx-1.8.1.drv': 23 dependencies couldn't be built
error: build of '/nix/store/byfjk01ggdr6i3gsh7pd77gfr9bz93xc-python3.6-Sphinx-1.8.1.drv', '/nix/store/qznpfb8hvzrwxypiqhza886rf5rq388c-python2.7-Sphinx-1.8.1.drv' failed
```
