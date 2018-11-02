From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade kicad 5.0.0 -> 5.0.1
Date: Fri, 02 Nov 2018 00:33:42 +0000
Message-ID: <49561.c435232620@nixpkgs.nixlore.dev>
In-Reply-To: <49561@nixpkgs.nixlore.dev>
References: <49561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49561#issuecomment-435232620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49561&attempt_id=8c70fd14-4438-4a71-aba7-a8d57c56178c)

Attempted: kicad

Partial log (click to expand)
```
shrinking /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/lib/kicad/plugins/3d/libs3d_plugin_oce.so
shrinking /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/lib/kicad/plugins/3d/libs3d_plugin_vrml.so
shrinking /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/lib/kicad/plugins/3d/libs3d_plugin_idf.so
shrinking /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/lib/python2.7/site-packages/_pcbnew.so
shrinking /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/lib/libkicad_3dsg.so.2.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/lib  /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/bin
patching script interpreter paths in /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1
/nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1/share/kicad/scripting/plugins/touch_slider_wizard.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/gz8x1i4c3ryya94nk2pyjivk0qmpjg38-kicad-5.0.1...
```
