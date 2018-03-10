From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Sat, 10 Mar 2018 03:42:27 +0000
Message-ID: <36721.c371999723@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-371999723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36721&attempt_id=5bf703da-53cb-434f-98b8-7421246bbd8f)

Partial log (click to expand)
```
-- Installing: /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/include/x265_config.h
-- Installing: /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/lib/libx265.151.dylib
-- Installing: /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/lib/libx265.dylib
-- Installing: /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/lib/pkgconfig/x265.pc
-- Installing: /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/bin/x265
post-installation fixup
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/lib  /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7/bin
patching script interpreter paths in /nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7
/nix/store/9rp7fmih01wga3h3x4pniyivpvbhqab9-x265-2.7
```
