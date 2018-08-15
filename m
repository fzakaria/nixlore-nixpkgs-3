From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Wed, 15 Aug 2018 09:46:23 +0000
Message-ID: <39125.c413148048@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-413148048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=8928cfe2-92a0-40cb-b41d-1b3827ad777e)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
             ^~~~~
             int
make[2]: *** [hdf/src/CMakeFiles/hdf-shared.dir/build.make:583: hdf/src/CMakeFiles/hdf-shared.dir/hkit.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:984: hdf/src/CMakeFiles/hdf-shared.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/nq55f8bi0mrqj4b0gixdw633ycfv606a-hdf-4.2.14.drv' failed with exit code 2
cannot build derivation '/nix/store/32hvi7zjxz3wfym22fs7cqqxw1f9rhcn-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h2zbg1f9wgldzpkj17a4drnmhbvm388y-saga-2.3.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xr2rdy2ai5006hginlbpmnymcrvi2p9j-saga-6.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h2zbg1f9wgldzpkj17a4drnmhbvm388y-saga-2.3.2.drv', '/nix/store/xr2rdy2ai5006hginlbpmnymcrvi2p9j-saga-6.3.0.drv' failed
```
