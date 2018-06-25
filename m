From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Mon, 25 Jun 2018 19:23:56 +0000
Message-ID: <42351.c400066716@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#issuecomment-400066716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42351&attempt_id=b0221d1d-7512-4c1b-8fd5-a78f72a487af)

Attempted: qt511.qmake, qt511.qttools

Partial log (click to expand)
```
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_designer_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_designer.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_uitools_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_uitools.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_uiplugin.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_help_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/733hix5qkdpqhzb7rf3xadvgrbiviqk3-qttools-5.11.1-dev/mkspecs/modules/qt_lib_help.pri'...
postPatchMkspecs
/nix/store/kpqr9l574d6qn5zd36hc6xh2sxy6vmk3-hook
/nix/store/96812fjlpyhllagqg0p18w7569n3cq2f-qttools-5.11.1
```
