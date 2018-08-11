From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sat, 11 Aug 2018 23:22:31 +0000
Message-ID: <39125.c412307860@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-412307860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=9ab710f7-2085-428e-b253-bbedb8860ca3)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
                                 int
/build/hdf-4.2.14/hdf/src/hdatainfo.h:56:16: error: unknown type name 'uintn'; did you mean 'int'?
   (int32 riid, uintn start_block, uintn info_count,
                ^~~~~
                int
building of '/nix/store/nq55f8bi0mrqj4b0gixdw633ycfv606a-hdf-4.2.14.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/k2bx54rlidrmsaq1v0ab1s74j9y0z67m-gdal-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/47wjxpgk64npf7lv7g6lnn9g2ahgbq16-saga-2.3.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2sws9gb4nryklcxf9c9qzha2zfgj0s4f-saga-6.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2sws9gb4nryklcxf9c9qzha2zfgj0s4f-saga-6.3.0.drv', '/nix/store/47wjxpgk64npf7lv7g6lnn9g2ahgbq16-saga-2.3.2.drv' failed
```
