From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pyls-black: init at 0.2.1
Date: Fri, 10 Aug 2018 12:49:42 +0000
Message-ID: <44869.c412072502@nixpkgs.nixlore.dev>
In-Reply-To: <44869@nixpkgs.nixlore.dev>
References: <44869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44869#issuecomment-412072502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44869&attempt_id=1ac61eee-4997-4687-886e-d634179e43b3)

Attempted: python3.pkgs.pyls-black

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/r75y9qqf9f32p4cjqjlckaw2c2rhbmwv-python3.6-Cython-0.28.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/6sshl95gk4dx70cic2djayx8si4zv45l-python3.6-PyStemmer-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bcfjvzslwynz82fxdw896j5cbmlsxs7x-python3.6-snowballstemmer-1.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nv2n000ypdf2206f5ryd4kz7dr4vkd07-python3.6-pydocstyle-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6ql0315rccilpxanvhyrylh5mmmwrnd9-python3.6-python-language-server-0.19.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9g7lj9nxf4fpnp6ymqsbb03s3idjkbn5-python3.6-pyls-black-0.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9g7lj9nxf4fpnp6ymqsbb03s3idjkbn5-python3.6-pyls-black-0.2.1.drv' failed
```
