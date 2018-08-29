From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix the xkb search path
Date: Wed, 29 Aug 2018 16:37:48 +0000
Message-ID: <45752.c417019965@nixpkgs.nixlore.dev>
In-Reply-To: <45752@nixpkgs.nixlore.dev>
References: <45752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45752#issuecomment-417019965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45752&attempt_id=37a80625-6a6c-4b70-b501-242483ce9481)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3...
wrapping `/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/bin/.xpra-wrapped'...
wrapping `/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/bin/xpra_browser'...
wrapping `/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/bin/xpra_launcher'...
wrapping `/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3/bin/xpra_signal_listener'...
running install tests
/nix/store/ld5n2d73729r4j72w3j4nilkp2n38500-xpra-2.3.3
```
