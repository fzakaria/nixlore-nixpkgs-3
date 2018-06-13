From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2018-03-10 -> 2018-06-12
Date: Wed, 13 Jun 2018 01:04:07 +0000
Message-ID: <41818.c396781115@nixpkgs.nixlore.dev>
In-Reply-To: <41818@nixpkgs.nixlore.dev>
References: <41818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41818#issuecomment-396781115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41818&attempt_id=f7e225ea-2f4d-4944-bc58-2bf14b484984)

Attempted: kicad-unstable

Partial log (click to expand)
```
shrinking /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/lib/kicad/plugins/3d/libs3d_plugin_vrml.so
shrinking /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/lib/kicad/plugins/3d/libs3d_plugin_idf.so
shrinking /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/lib/python2.7/site-packages/_pcbnew.so
shrinking /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/lib/libkicad_3dsg.so.2.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/lib  /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/bin
patching script interpreter paths in /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12
/nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12/share/kicad/scripting/plugins/touch_slider_wizard.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
checking for references to /build in /nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12...
/nix/store/yw6gh5npq5bcdpfxqd4wk6533qb2fs62-kicad-unstable-2018-06-12
```
