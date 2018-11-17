From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtwebkit: fix build on Darwin
Date: Sat, 17 Nov 2018 23:07:17 +0000
Message-ID: <50521.c439654254@nixpkgs.nixlore.dev>
In-Reply-To: <50521@nixpkgs.nixlore.dev>
References: <50521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50521#issuecomment-439654254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50521&attempt_id=8035b112-f3a2-4ddf-a370-ac5d93b3e4aa)

Attempted: qt5.qtwebkit

Partial log (click to expand)
```
Call Stack (most recent call first):
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/fyi69y54k76nlanr5zcc2fmyy270q1cv-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
error: build of '/nix/store/fyi69y54k76nlanr5zcc2fmyy270q1cv-qtwebkit-5.212-alpha-01-26-2018.drv' failed
```
