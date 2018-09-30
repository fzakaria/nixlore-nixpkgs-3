From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-mapnik: Fix build
Date: Sun, 30 Sep 2018 15:00:41 +0000
Message-ID: <47557.c425726912@nixpkgs.nixlore.dev>
In-Reply-To: <47557@nixpkgs.nixlore.dev>
References: <47557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47557#issuecomment-425726912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47557&attempt_id=6b77e256-2380-4b6a-9b4c-528163f9cb2e)

Attempted: mapnik

Partial log (click to expand)
```
Install file: "fonts/dejavu-fonts-ttf-2.37/ttf/DejaVuSerifCondensed-Italic.ttf" as "/nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20/lib/mapnik/fonts/DejaVuSerifCondensed-Italic.ttf"
Install file: "fonts/dejavu-fonts-ttf-2.37/ttf/DejaVuSerifCondensed.ttf" as "/nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20/lib/mapnik/fonts/DejaVuSerifCondensed.ttf"
scons: done building targets.
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20/lib  /nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20/bin
patching script interpreter paths in /nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20
/nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/rs1wbas1i545a3pv4ags23vkim923bmp-mapnik-3.0.20
```
