From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 11:51:48 +0000
Message-ID: <41894.c399416787@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399416787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=5efa1c67-db45-4a40-b820-3ab68923fb02)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
cannot build derivation '/nix/store/3lpvnqhnz9qgmhjmmfc9r85i2gdl0lb5-absolute_gir_path.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9jx0jc7zjr0d9ym8j3mgf45vh7b6j3x2-python3.6-pycairo-1.16.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dl5mz51h61gdbriasjj0yv62jykv40vv-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9wnnh7vznnm8a6j1sz5clvxaj3immqig-python3.6-pygobject-3.26.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/iwqyqsp3z7wridns8pby6xjfd47my5z1-python3.6-dbus-python-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9aqh6bqqfnm225rd5zgxi2ggpv27gxvg-python3.6-cryptography-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ryb2xycfarb54wbzlaw4z3kdyh19vh37-python3.6-secretstorage-2.3.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iaj2rprwq2l5bzpp47fw8yvs0xzfxhgp-python3.6-keyring-12.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/axryqplacnqd1rkn7sby9hdp53infvrj-jrnl-1.9.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/axryqplacnqd1rkn7sby9hdp53infvrj-jrnl-1.9.8.drv' failed
```
