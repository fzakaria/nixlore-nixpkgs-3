From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: 1.3.28 -> 1.3.29
Date: Mon, 30 Apr 2018 23:30:59 +0000
Message-ID: <39771.c385558844@nixpkgs.nixlore.dev>
In-Reply-To: <39771@nixpkgs.nixlore.dev>
References: <39771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39771#issuecomment-385558844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39771&attempt_id=d4ff8bbe-dc43-49f8-9f93-c331317a5c2f)

Attempted: graphicsmagick

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/lib  /nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/bin
patching script interpreter paths in /nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/bin/GraphicsMagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/bin/GraphicsMagick-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/bin/GraphicsMagick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/lib/libGraphicsMagick.3.dylib: fixing dylib
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/lib/libGraphicsMagick++.12.dylib: fixing dylib
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29/lib/libGraphicsMagickWand.2.dylib: fixing dylib
/nix/store/1n226f6fg223gfg1wwycpdvv50bl1f5q-graphicsmagick-1.3.29
```
