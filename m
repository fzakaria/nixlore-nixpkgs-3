From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.2.6 -> 2.3
Date: Thu, 17 May 2018 05:59:51 +0000
Message-ID: <40629.c389754021@nixpkgs.nixlore.dev>
In-Reply-To: <40629@nixpkgs.nixlore.dev>
References: <40629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40629#issuecomment-389754021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40629&attempt_id=c9b9dacc-6a32-4c6d-95f7-3bfd99245b1f)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/lib/xpra/auth_dialog: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3...
wrapping `/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/bin/xpra_launcher'...
wrapping `/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/bin/.xpra-wrapped'...
wrapping `/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/bin/xpra_signal_listener'...
wrapping `/nix/store/qj6c3wgczrd94h9xc80nx6idcimyx77r-xpra-2.3/bin/xpra_browser'...
running install tests
```
