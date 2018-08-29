From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix the xkb search path
Date: Wed, 29 Aug 2018 16:34:39 +0000
Message-ID: <45752.c417018895@nixpkgs.nixlore.dev>
In-Reply-To: <45752@nixpkgs.nixlore.dev>
References: <45752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45752#issuecomment-417018895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45752&attempt_id=1e299874-ebba-44c4-a063-96801938c691)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/bin/xpra_udev_product_version: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/bin/xpra_Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3...
wrapping `/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/bin/.xpra-wrapped'...
wrapping `/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/bin/xpra_launcher'...
wrapping `/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/bin/xpra_browser'...
wrapping `/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3/bin/xpra_signal_listener'...
running install tests
/nix/store/4s0am1b58kaqbdqyfh9xhxjg2g68h8xz-xpra-2.3.3
```
