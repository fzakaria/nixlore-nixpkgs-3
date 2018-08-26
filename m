From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 18:52:29 +0000
Message-ID: <45657.c416060310@nixpkgs.nixlore.dev>
In-Reply-To: <45657@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#issuecomment-416060310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45657&attempt_id=3dc61e8d-64e2-4338-93c3-cb76282f6df6)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/lib64/navit/gui/libgui_internal.so
shrinking /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/lib64/navit/osd/libosd_core.so
shrinking /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/bin/navit
shrinking /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/bin/maptool
gzipping man pages under /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/lib64  /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/bin
patching script interpreter paths in /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1
checking for references to /build in /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1...
moving /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/lib64/* to /nix/store/clvf0xajfxvqhkp57ggpxrvnfmfjj5dx-navit-0.5.1/lib
```
