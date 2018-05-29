From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlocation: enable parallel building
Date: Tue, 29 May 2018 12:55:05 +0000
Message-ID: <41205.c392765437@nixpkgs.nixlore.dev>
In-Reply-To: <41205@nixpkgs.nixlore.dev>
References: <41205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41205#issuecomment-392765437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41205&attempt_id=79afa860-b55f-4daf-97ae-2b8da20ffc30)

Attempted: qt59.qtlocation, qt510.qtlocation

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/lib
patching script interpreter paths in /nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev
checking for references to /build in /nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location_private.pri'...
postPatchMkspecs
postPatchMkspecs
```
