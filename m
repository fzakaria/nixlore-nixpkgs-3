From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Mon, 12 Nov 2018 22:03:56 +0000
Message-ID: <50286.c438044264@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-438044264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50286&attempt_id=395b7198-ae0f-4ad8-88cb-ecb84a2e92ae)

Attempted: lib2geom

Partial log (click to expand)
```
         17 - sbasis-test (Failed)
         18 - sbasis-text-test (Failed)
         19 - root-find-test (Failed)
         20 - implicitization-test (Failed)
Errors while running CTest
FAILED: CMakeFiles/test.util
cd /build/lib2geom-1.0.0/build && /nix/store/sxxy01wn82n7wjl5a384344m2i4xszx6-cmake-3.12.1/bin/ctest --force-new-ctest-process
ninja: build stopped: subcommand failed.
builder for '/nix/store/qpakh2q8zp9a8yxrkrp7q78nnvmy1z3d-lib2geom-1.0.0.drv' failed with exit code 1
error: build of '/nix/store/qpakh2q8zp9a8yxrkrp7q78nnvmy1z3d-lib2geom-1.0.0.drv' failed
```
