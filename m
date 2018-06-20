From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.pavucontrol-qt: fix build
Date: Wed, 20 Jun 2018 22:09:00 +0000
Message-ID: <42310.c398913545@nixpkgs.nixlore.dev>
In-Reply-To: <42310@nixpkgs.nixlore.dev>
References: <42310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42310#issuecomment-398913545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42310&attempt_id=c8607ae2-9d8b-4534-b953-9a6729baad35)

Attempted: lxqt.pavucontrol-qt

Partial log (click to expand)
```
  A required package was not found
Call Stack (most recent call first):
  /nix/store/s9kqfwycz18hk37127ynj2azx4vf537a-cmake-3.11.2/share/cmake-3.11/Modules/FindPkgConfig.cmake:585 (_pkg_check_modules_internal)
  CMakeLists.txt:37 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-pavucontrol-qt-0.4.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/x3hilm0wdshck3qln614a47hl5743ig9-pavucontrol-qt-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/x3hilm0wdshck3qln614a47hl5743ig9-pavucontrol-qt-0.4.0.drv' failed
```
