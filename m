From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: port to gtk3
Date: Thu, 04 Oct 2018 01:55:35 +0000
Message-ID: <46613.c426859820@nixpkgs.nixlore.dev>
In-Reply-To: <46613@nixpkgs.nixlore.dev>
References: <46613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46613#issuecomment-426859820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46613&attempt_id=36ef95a1-b2e3-462d-b485-2699877598c7)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python"
/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3...
wrapping `/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/bin/.xpra_signal_listener-wrapped'...
wrapping `/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/bin/.xpra_launcher-wrapped'...
wrapping `/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/bin/.xpra_browser-wrapped'...
wrapping `/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3/bin/.xpra-wrapped'...
/nix/store/6qlc05487h045wzkq90y93s0lyd2zv2h-xpra-2.3.3
```
