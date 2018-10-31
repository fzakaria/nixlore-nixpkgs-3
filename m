From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxplugins-lv2: init at 0.5
Date: Wed, 31 Oct 2018 17:36:37 +0000
Message-ID: <48847.c434780176@nixpkgs.nixlore.dev>
In-Reply-To: <48847@nixpkgs.nixlore.dev>
References: <48847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48847#issuecomment-434780176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48847&attempt_id=aa63bc85-aa94-4a65-b8fc-29026e5bf983)

Attempted: gxplugins-lv2

Partial log (click to expand)
```
shrinking /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5/lib/lv2/gx_SunFace.lv2/gx_SunFace.so
shrinking /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5/lib/lv2/gx_liquiddrive.lv2/gx_liquiddrive_ui.so
shrinking /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5/lib/lv2/gx_liquiddrive.lv2/gx_liquiddrive.so
shrinking /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5/lib/lv2/gx_uvox.lv2/gx_uvox.so
shrinking /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5/lib/lv2/gx_uvox.lv2/gx_uvox_ui.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5/lib
patching script interpreter paths in /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5
checking for references to /build in /nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5...
/nix/store/cg4xxmx1hrw3mgl2nljy2gr85i08cvd8-GxPlugins.lv2-0.5
```
