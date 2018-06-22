From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 12:07:57 +0000
Message-ID: <41894.c399420772@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399420772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=dff1ecd9-206a-40bf-b5d0-693c91c778ac)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x7mapmpfvwkmdbcmfnp3kz4l2ymfx4qg-python3.6-dbus-python-1.2.4
checking for references to /build in /nix/store/x7mapmpfvwkmdbcmfnp3kz4l2ymfx4qg-python3.6-dbus-python-1.2.4...
running install tests
installcheck flags: SHELL=/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash installcheck
make: Nothing to be done for 'installcheck'.
cannot build derivation '/nix/store/9aqh6bqqfnm225rd5zgxi2ggpv27gxvg-python3.6-cryptography-2.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ryb2xycfarb54wbzlaw4z3kdyh19vh37-python3.6-secretstorage-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iaj2rprwq2l5bzpp47fw8yvs0xzfxhgp-python3.6-keyring-12.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/axryqplacnqd1rkn7sby9hdp53infvrj-jrnl-1.9.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/axryqplacnqd1rkn7sby9hdp53infvrj-jrnl-1.9.8.drv' failed
```
