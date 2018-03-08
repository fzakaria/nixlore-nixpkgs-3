From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocr: 0.50 -> 0.51
Date: Thu, 08 Mar 2018 20:43:19 +0000
Message-ID: <36563.c371617950@nixpkgs.nixlore.dev>
In-Reply-To: <36563@nixpkgs.nixlore.dev>
References: <36563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36563#issuecomment-371617950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36563&attempt_id=008ab5ec-96f7-4ff0-b8e7-0aaf0f463ddf)

Partial log (click to expand)
```
shrinking /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/bin/gocr
shrinking /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/lib/libPgm2asc.so
shrinking /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/lib/libPgm2asc.0.51.so
gzipping man pages under /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/lib  /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/bin
patching script interpreter paths in /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51
/nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51/bin/gocr.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51...
/nix/store/4nhgchcs6j51bm3g998h1fbaik98qj97-gocr-0.51
```
