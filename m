From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geant4 overhaul
Date: Mon, 03 Sep 2018 23:28:26 +0000
Message-ID: <46019.c418205008@nixpkgs.nixlore.dev>
In-Reply-To: <46019@nixpkgs.nixlore.dev>
References: <46019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46019#issuecomment-418205008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46019&attempt_id=6fb5e198-73a9-449c-a334-a7368a62f8fb)

Attempted: g4py, geant4

Partial log (click to expand)
```
  Apple X11 OpenGL GL/gl.h NOTFOUND
Call Stack (most recent call first):
  cmake/Modules/G4CMakeMain.cmake:64 (include)
  CMakeLists.txt:56 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-0/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/40hwjki54ysksl1mjhl9hai2sqjq75i4-geant4-10.4.1.drv' failed with exit code 1
error: build of '/nix/store/40hwjki54ysksl1mjhl9hai2sqjq75i4-geant4-10.4.1.drv', '/nix/store/smibv9bp61nzmrdgdcqfl8411q2df62d-g4py-10.4.1.drv' failed
```
