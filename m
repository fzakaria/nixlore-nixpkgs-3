From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlocation: enable parallel building
Date: Tue, 29 May 2018 13:06:01 +0000
Message-ID: <41205.c392768568@nixpkgs.nixlore.dev>
In-Reply-To: <41205@nixpkgs.nixlore.dev>
References: <41205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41205#issuecomment-392768568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41205&attempt_id=13c00f02-fdb9-4b8a-b8a2-9da89b5dd0fa)

Attempted: qt59.qtlocation, qt510.qtlocation

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/l5r99ldpirijwc5n8c6yniw1dbbyi55x-qtlocation-5.10.1-dev
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/l5r99ldpirijwc5n8c6yniw1dbbyi55x-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/l5r99ldpirijwc5n8c6yniw1dbbyi55x-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/l5r99ldpirijwc5n8c6yniw1dbbyi55x-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/l5r99ldpirijwc5n8c6yniw1dbbyi55x-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location_private.pri'...
postPatchMkspecs
postPatchMkspecs
/nix/store/v4m5f4pi7pn23pridjmhssw3fvv1fw08-qtlocation-5.9.3-bin
/nix/store/yql42sik093xc2a0r6bpqxqmhzky0rmf-qtlocation-5.10.1-bin
```
