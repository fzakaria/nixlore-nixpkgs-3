From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch shebang for macOS
Date: Fri, 27 Jul 2018 09:55:07 +0000
Message-ID: <44147.c408371686@nixpkgs.nixlore.dev>
In-Reply-To: <44147@nixpkgs.nixlore.dev>
References: <44147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44147#issuecomment-408371686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44147&attempt_id=26cf6791-2873-47e3-85d4-19f4724fd826)

Attempted: mpv

Partial log (click to expand)
```
[1/1] Compiling version.sh
[  2/418] Processing osdep/macOS_swift.o osdep/macOS_swift.h osdep/macOS_swift.swiftmodule: osdep/macOS_mpv_helper.swift video/out/cocoa-cb/events_view.swift video/out/cocoa-cb/video_layer.swift video/out/cocoa-cb/window.swift video/out/cocoa_cb_common.swift -> build/osdep/macOS_swift.o build/osdep/macOS_swift.h build/osdep/macOS_swift.swiftmodule
[  3/418] Compiling TOOLS/osxbundle/mpv.app/Contents/Resources/icon.icns
/bin/sh: []: command not found

Waf: Leaving directory `/private/tmp/nix-build-mpv-0.29.0.drv-0/source/build'
Build failed
 -> task in 'osdep/macOS_swift.o osdep/macOS_swift.h osdep/macOS_swift.swiftmodule' failed with exit status 127 (run with -v to display more information)
builder for '/nix/store/d0xjwjqyxibzvnni9k0pic76zgsqadkd-mpv-0.29.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/d0xjwjqyxibzvnni9k0pic76zgsqadkd-mpv-0.29.0.drv' failed
```
