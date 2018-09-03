From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 18:19:02 +0000
Message-ID: <45967.c418172697@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418172697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45967&attempt_id=8e4909a9-8c2e-4bc8-bcd2-0879dfa06d31)

Attempted: imgcat, photoflow, sayonara

The following builds were skipped because they don't evaluate on x86_64-darwin: valadoc, SkypeExport, amule, xfce4-13.xfce4-mixer

Partial log (click to expand)
```
  /nix/store/8xgahdxgi031di7pwd2b5hz436qlk2xx-cmake-3.11.2/share/cmake-3.11/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindMacIntegration.cmake:27 (find_package_handle_standard_args)
  CMakeLists.txt:121 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-photoflow-unstable-2018-08-28.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-photoflow-unstable-2018-08-28.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/qsg0mmm0ggfcsjzpgfv0i8ybb4bm66lf-photoflow-unstable-2018-08-28.drv' failed with exit code 1
error: build of '/nix/store/n6w6b411v02jx5vjfvwzbpk0y3q0vgy1-sayonara-player-1.1.1-git1-20180828.drv', '/nix/store/qsg0mmm0ggfcsjzpgfv0i8ybb4bm66lf-photoflow-unstable-2018-08-28.drv' failed
```
