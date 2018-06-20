From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.pavucontrol-qt: fix build
Date: Wed, 20 Jun 2018 22:08:46 +0000
Message-ID: <42310.c398913496@nixpkgs.nixlore.dev>
In-Reply-To: <42310@nixpkgs.nixlore.dev>
References: <42310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42310#issuecomment-398913496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42310&attempt_id=ba80aa40-8d93-4df1-a4c5-c426916505de)

Attempted: lxqt.lxqt-build-tools, lxqt.pavucontrol-qt

Partial log (click to expand)
```
Call Stack (most recent call first):
  /nix/store/s9kqfwycz18hk37127ynj2azx4vf537a-cmake-3.11.2/share/cmake-3.11/Modules/FindPkgConfig.cmake:585 (_pkg_check_modules_internal)
  CMakeLists.txt:17 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-lxqt-build-tools-0.5.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/j1zgp6miwnq59vf86n29ka96qlcgl00h-lxqt-build-tools-0.5.0.drv' failed with exit code 1
cannot build derivation '/nix/store/zzdxx7nwhc07xxbqsbmkq0fbs9jjj2br-pavucontrol-qt-0.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j1zgp6miwnq59vf86n29ka96qlcgl00h-lxqt-build-tools-0.5.0.drv', '/nix/store/zzdxx7nwhc07xxbqsbmkq0fbs9jjj2br-pavucontrol-qt-0.4.0.drv' failed
```
