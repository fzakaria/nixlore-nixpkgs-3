From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxplugins-lv2: init at 0.5
Date: Wed, 24 Oct 2018 07:28:48 +0000
Message-ID: <48847.c432544358@nixpkgs.nixlore.dev>
In-Reply-To: <48847@nixpkgs.nixlore.dev>
References: <48847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48847#issuecomment-432544358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48847&attempt_id=68404a1d-3700-4df5-93a8-ce08da71a2d2)

Attempted: gxplugins.lv2

Partial log (click to expand)
```
shrinking /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5/lib/lv2/gx_maestro_fz1s.lv2/gx_maestro_fz1s.so
shrinking /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5/lib/lv2/gx_saturate.lv2/gx_saturate_ui.so
shrinking /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5/lib/lv2/gx_saturate.lv2/gx_saturate.so
shrinking /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5/lib/lv2/gx_sd1sim.lv2/gx_sd1sim_ui.so
shrinking /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5/lib/lv2/gx_sd1sim.lv2/gx_sd1sim.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5/lib
patching script interpreter paths in /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5
checking for references to /build in /nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5...
/nix/store/n2lqaqxxn5hfgiid0w53r9qkhjpp3yjf-GxPlugins.lv2-0.5
```
