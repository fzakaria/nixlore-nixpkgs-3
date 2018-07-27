From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.28.2 -> 0.29.0
Date: Fri, 27 Jul 2018 09:44:16 +0000
Message-ID: <43977.c408369043@nixpkgs.nixlore.dev>
In-Reply-To: <43977@nixpkgs.nixlore.dev>
References: <43977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43977#issuecomment-408369043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43977&attempt_id=d69b277f-265a-4d5f-9f39-4d1c7131b65d)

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
builder for '/nix/store/g4kxr9ii2548i8v8drkxm5z0m6zaw5mn-mpv-0.29.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/g4kxr9ii2548i8v8drkxm5z0m6zaw5mn-mpv-0.29.0.drv' failed
```
