From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlocation: enable parallel building
Date: Tue, 29 May 2018 12:53:56 +0000
Message-ID: <41205.c392765110@nixpkgs.nixlore.dev>
In-Reply-To: <41205@nixpkgs.nixlore.dev>
References: <41205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41205#issuecomment-392765110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41205&attempt_id=ca18a202-2943-4f96-ba86-6e61d88242ee)

Attempted: qt5.qtlocation

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev
checking for references to /build in /nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ssn5c3jkp1yv5s8w8bglka5kgwf54nfd-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning_private.pri'...
postPatchMkspecs
postPatchMkspecs
/nix/store/1n8asbiw3b2g0gwpcwi7vlpmz46bg6ip-qtlocation-5.10.1-bin
```
