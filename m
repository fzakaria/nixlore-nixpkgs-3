From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.14.0 -> 3.14.2
Date: Fri, 23 Mar 2018 00:51:36 +0000
Message-ID: <37678.c375504289@nixpkgs.nixlore.dev>
In-Reply-To: <37678@nixpkgs.nixlore.dev>
References: <37678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37678#issuecomment-375504289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37678&attempt_id=ce52c62b-bb46-487b-bdaf-ffb6d5b600db)

Attempted: mopidy-iris

Partial log (click to expand)
```
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9'
FAILED: meson-install 
/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3.6m /nix/store/n0m1fh2cfp751ifdakwxgl3ngf4cxamm-meson-0.44.0/bin/meson --internal install /tmp/nix-build-glib-networking-2.56.0.drv-0/glib-networking-2.56.0/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for ‘/nix/store/az4mcgkvgj04aj2kyclkki9iq5spl54s-glib-networking-2.56.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/1hdpf4m8xk3lcpwb2whazgdvfwv9zbmp-mopidy-2.1.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/943lzr97q971yx3n5yrqy50yaw8b5iql-mopidy-local-images-1.0.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bqp2pibpr2fmyn7ri77l7q9yg9x2nv3d-Mopidy-Iris-3.14.2.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/bqp2pibpr2fmyn7ri77l7q9yg9x2nv3d-Mopidy-Iris-3.14.2.drv’ failed
```
