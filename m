From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 12 Jul 2018 18:49:23 +0000
Message-ID: <40618.c404613006@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-404613006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=3fd58370-7695-40d2-8f09-2c66358eb09a)

Attempted: g4py

Partial log (click to expand)
```
Call Stack (most recent call first):
  cmake/Modules/G4CMakeMain.cmake:64 (include)
  CMakeLists.txt:56 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-0/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/4f88ra7r5rfcyhb2ld8l7q9qgg5d8vzh-geant4-10.4.1.drv' failed with exit code 1
cannot build derivation '/nix/store/k7r5363p2wmvdw9rlzz31592xmqmfd0k-g4py-10.4.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k7r5363p2wmvdw9rlzz31592xmqmfd0k-g4py-10.4.1.drv' failed
```
