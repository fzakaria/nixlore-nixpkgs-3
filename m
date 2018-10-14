From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: 3.0.20 -> 3.0.21
Date: Sun, 14 Oct 2018 13:51:34 +0000
Message-ID: <48398.c429628160@nixpkgs.nixlore.dev>
In-Reply-To: <48398@nixpkgs.nixlore.dev>
References: <48398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48398#issuecomment-429628160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48398&attempt_id=141caabd-1803-40db-9402-41627e384c7a)

Attempted: mapnik

Partial log (click to expand)
```
Install file: "fonts/dejavu-fonts-ttf-2.37/ttf/DejaVuSerifCondensed-Italic.ttf" as "/nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21/lib/mapnik/fonts/DejaVuSerifCondensed-Italic.ttf"
Install file: "fonts/dejavu-fonts-ttf-2.37/ttf/DejaVuSerifCondensed.ttf" as "/nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21/lib/mapnik/fonts/DejaVuSerifCondensed.ttf"
scons: done building targets.
glibPreFixupPhase
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21/lib  /nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21/bin
patching script interpreter paths in /nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21
/nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/bash"
/nix/store/7l7hrk7yp2fk4l5iz04gpxmcll636rrw-mapnik-3.0.21
```
