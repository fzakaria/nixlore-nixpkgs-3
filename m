From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 26 Sep 2018 22:37:38 +0000
Message-ID: <46852.c424891969@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-424891969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=6cff6d73-f921-4717-9fc3-074d780c0be2)

Attempted: pythonPackages.sqlalchemy, python3Packages.sqlalchemy

Partial log (click to expand)
```
cannot build derivation '/nix/store/hikb9d7ci2lyrw2bnrvi37ycxzi706by-python3.6-pluggy-0.7.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/363k1hqd3my8dm5vlb3j30k3sfc1n26y-python3.6-py-1.5.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/dj4hl7hkrypglmxyz4skvfafzsdabbwx-python3.6-traceback2-1.4.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/0ikjhck0vmjia4hw1lrrhhzy1yi4d76x-python2.7-SQLAlchemy-1.2.11.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/vjcqvyj0hvpwl2s2dafy97c30xg7kfhf-python3.6-unittest2-1.1.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/km6a5a1j58hhywhjdqgvjmvrl704d7sz-python3.6-funcsigs-1.0.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gixxcpi54qdm7lr47f8bf8fi7xzaik0h-python3.6-mock-2.0.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/nnjpikvq99wfk1sjsb0r262mdq4fz4qa-python3.6-pytest-3.7.4.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/pj9m99zngh0hkx0i2y6hb77cmqkvzbfk-python3.6-SQLAlchemy-1.2.11.drv': 6 dependencies couldn't be built
error: build of '/nix/store/0ikjhck0vmjia4hw1lrrhhzy1yi4d76x-python2.7-SQLAlchemy-1.2.11.drv', '/nix/store/pj9m99zngh0hkx0i2y6hb77cmqkvzbfk-python3.6-SQLAlchemy-1.2.11.drv' failed
```
