From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] geant4 overhaul
Date: Thu, 16 Aug 2018 19:03:22 +0000
Message-ID: <40618.c413651611@nixpkgs.nixlore.dev>
In-Reply-To: <40618@nixpkgs.nixlore.dev>
References: <40618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40618#issuecomment-413651611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40618&attempt_id=032efde1-801a-486c-9d2a-af8083c42942)

Attempted: g4py, geant4

Partial log (click to expand)
```
  Apple X11 OpenGL GL/gl.h NOTFOUND
Call Stack (most recent call first):
  cmake/Modules/G4CMakeMain.cmake:64 (include)
  CMakeLists.txt:56 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-geant4-10.4.1.drv-0/geant4.10.04.p01/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/5ni9xjxf101lr6gdcmi6lca3mrlmn2mn-geant4-10.4.1.drv' failed with exit code 1
error: build of '/nix/store/5ni9xjxf101lr6gdcmi6lca3mrlmn2mn-geant4-10.4.1.drv', '/nix/store/famrh3mr0af5ischdrmzp3c13zgq4a73-g4py-10.4.1.drv' failed
```
