From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.11.1 -> 2.12.0
Date: Fri, 08 Jun 2018 12:10:51 +0000
Message-ID: <41678.c395741867@nixpkgs.nixlore.dev>
In-Reply-To: <41678@nixpkgs.nixlore.dev>
References: <41678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41678#issuecomment-395741867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41678&attempt_id=f936f7e7-7a86-4012-99f9-a9bdaaec116d)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0/lib
patching script interpreter paths in /nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0
/nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0/lib/librealsense2.2.12.0.dylib: fixing dylib
/nix/store/lc5acdi3x6zin2cy16ryrjpyl5salk2d-librealsense-2.12.0
```
