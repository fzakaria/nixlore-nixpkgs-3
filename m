From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 12 Aug 2018 22:36:33 +0000
Message-ID: <39125.c412376675@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-412376675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=a608d6c3-7d55-4de9-8e8d-cf2509038882)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
       ^~~~
/build/hdf-4.2.14/hdf/src/hfile.h:302:7: error: unknown type name 'intn'
       intn       an_num[4];   /* Holds number of annotations found of each type */
       ^~~~
/build/hdf-4.2.14/hdf/src/hfile.h:277:7: error: unknown type name 'intn'
building of '/nix/store/nq55f8bi0mrqj4b0gixdw633ycfv606a-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/k2bx54rlidrmsaq1v0ab1s74j9y0z67m-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3160ik6jgfb8wbswjjq3wqsi7g51ixbx-saga-2.3.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xhrf36l2zb0kdfdzzq27wz7yzzvxrhzv-saga-6.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3160ik6jgfb8wbswjjq3wqsi7g51ixbx-saga-2.3.2.drv', '/nix/store/xhrf36l2zb0kdfdzzq27wz7yzzvxrhzv-saga-6.3.0.drv' failed
```
