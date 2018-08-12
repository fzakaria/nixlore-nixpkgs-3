From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 12 Aug 2018 22:08:14 +0000
Message-ID: <39125.c412375272@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-412375272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=1665dfe2-0b6e-4fa1-a721-8bd30b1c0917)

Attempted: libharu, libiodbc, saga, saga_2_3_2, vigra

Partial log (click to expand)
```
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libta_morphometry.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libgrid_calculus_bsl.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libsim_hydrology.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libio_table.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libta_channels.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libshapes_tools.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libgrid_gridding.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/saga/libshapes_points.dylib: fixing dylib
/nix/store/050vb7m8zffl549hkwhg1rsif1gcvmzb-saga-2.3.2/lib/libsaga_gdi-2.3.2.dylib: fixing dylib
error: build of '/nix/store/llljbc1bssm75g4rgmfzzfyr7737vxlk-saga-6.3.0.drv' failed
```
