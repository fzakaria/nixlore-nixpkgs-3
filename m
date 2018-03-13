From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtlocation: fix darwin build
Date: Tue, 13 Mar 2018 22:38:04 +0000
Message-ID: <36847.c372842725@nixpkgs.nixlore.dev>
In-Reply-To: <36847@nixpkgs.nixlore.dev>
References: <36847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36847#issuecomment-372842725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36847&attempt_id=cf0c967c-47ee-4bea-9e90-99a04bf9d120)

Attempted: qt5.qtlocation

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mfj027damanfk1bs5ww7hwdzw8w9xagi-qtlocation-5.10.1-dev/lib
patching script interpreter paths in /nix/store/mfj027damanfk1bs5ww7hwdzw8w9xagi-qtlocation-5.10.1-dev
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/mfj027damanfk1bs5ww7hwdzw8w9xagi-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/mfj027damanfk1bs5ww7hwdzw8w9xagi-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/mfj027damanfk1bs5ww7hwdzw8w9xagi-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_positioning_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/mfj027damanfk1bs5ww7hwdzw8w9xagi-qtlocation-5.10.1-dev/mkspecs/modules/qt_lib_location_private.pri'...
postPatchMkspecs
postPatchMkspecs
/nix/store/frbnnqpdfldrh55ziydnjiwx4vv6f8lq-qtlocation-5.10.1-bin
```
