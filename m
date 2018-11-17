From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtmacextras: include cf-private on darwin
Date: Sat, 17 Nov 2018 21:13:38 +0000
Message-ID: <50524.c439648070@nixpkgs.nixlore.dev>
In-Reply-To: <50524@nixpkgs.nixlore.dev>
References: <50524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50524#issuecomment-439648070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50524&attempt_id=26c0a94d-a549-45ed-83d9-f725728cfb84)

Attempted: qt5.qtmacextras

Partial log (click to expand)
```
/nix/store/f49fyhmw5wd5iid7s8lr8gzp1ajhksbn-qtmacextras-5.11.1/lib/libQt5MacExtras.5.11.1.dylib: fixing dylib
/nix/store/f49fyhmw5wd5iid7s8lr8gzp1ajhksbn-qtmacextras-5.11.1/lib/libQt5MacExtras.5.11.1.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nw994kjbv8cpwy23mykb3c1jgghrvyyh-qtmacextras-5.11.1-dev/lib
patching script interpreter paths in /nix/store/nw994kjbv8cpwy23mykb3c1jgghrvyyh-qtmacextras-5.11.1-dev
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/nw994kjbv8cpwy23mykb3c1jgghrvyyh-qtmacextras-5.11.1-dev/mkspecs/modules/qt_lib_macextras.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/nw994kjbv8cpwy23mykb3c1jgghrvyyh-qtmacextras-5.11.1-dev/mkspecs/modules/qt_lib_macextras_private.pri'...
postPatchMkspecs
/nix/store/f49fyhmw5wd5iid7s8lr8gzp1ajhksbn-qtmacextras-5.11.1
```
