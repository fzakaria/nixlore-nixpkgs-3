From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 17.9.0 -> 18.2.2
Date: Sun, 25 Feb 2018 12:36:39 +0000
Message-ID: <34784.c368305829@nixpkgs.nixlore.dev>
In-Reply-To: <34784@nixpkgs.nixlore.dev>
References: <34784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34784#issuecomment-368305829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34784&attempt_id=01fe1245-7c64-4356-912a-20f1f5cd1ed9)

Partial log (click to expand)
```
checking for references to /build in /nix/store/7g6hi2ja767x8nhx0v32yjxqzg5rzm0h-qtscript-5.10.0-dev...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/7g6hi2ja767x8nhx0v32yjxqzg5rzm0h-qtscript-5.10.0-dev/mkspecs/modules/qt_lib_scripttools_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/7g6hi2ja767x8nhx0v32yjxqzg5rzm0h-qtscript-5.10.0-dev/mkspecs/modules/qt_lib_scripttools.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/7g6hi2ja767x8nhx0v32yjxqzg5rzm0h-qtscript-5.10.0-dev/mkspecs/modules/qt_lib_script_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/7g6hi2ja767x8nhx0v32yjxqzg5rzm0h-qtscript-5.10.0-dev/mkspecs/modules/qt_lib_script.pri'...
postPatchMkspecs
postPatchMkspecs
cannot build derivation '/nix/store/pzw5104j7fs2bjg9xrrywddj17sd5isf-smplayer-18.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pzw5104j7fs2bjg9xrrywddj17sd5isf-smplayer-18.2.2.drv' failed
```
