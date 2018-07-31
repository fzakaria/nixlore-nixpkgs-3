From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add lcms2 support
Date: Tue, 31 Jul 2018 23:13:54 +0000
Message-ID: <44243.c409397729@nixpkgs.nixlore.dev>
In-Reply-To: <44243@nixpkgs.nixlore.dev>
References: <44243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44243#issuecomment-409397729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44243&attempt_id=b5726b54-02f5-40eb-b00c-e82302fb1d90)

Attempted: mpv

Partial log (click to expand)
```
[  9/418] Compiling etc/builtin.conf
[ 10/418] Compiling sub/osd_font.otf
[ 11/418] Compiling player/lua/defaults.lua
/bin/sh: []: command not found

Waf: Leaving directory `/private/tmp/nix-build-mpv-0.29.0.drv-0/source/build'
Build failed
 -> task in 'osdep/macOS_swift.o osdep/macOS_swift.h osdep/macOS_swift.swiftmodule' failed with exit status 127 (run with -v to display more information)
builder for '/nix/store/digyc8aq1ky9swf1p5drk0v3xwj24izh-mpv-0.29.0.drv' failed with exit code 1
error: build of '/nix/store/digyc8aq1ky9swf1p5drk0v3xwj24izh-mpv-0.29.0.drv' failed
```
