From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 12:39:13 +0000
Message-ID: <37995.c376871629@nixpkgs.nixlore.dev>
In-Reply-To: <37995@nixpkgs.nixlore.dev>
References: <37995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37995#issuecomment-376871629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37995&attempt_id=87191886-a1dc-463e-850e-5115acfecd0d)

Attempted: mate.libmatekbd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1
shrinking /nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1/lib/libmatekbdui.so.4.2.0
shrinking /nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1/lib/libmatekbd.so.4.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1/lib
patching script interpreter paths in /nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1
checking for references to /build in /nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1...
/nix/store/8xg65wm90pl51pk04n0445v1x7pxqxkd-libmatekbd-1.20.1
```
