From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.2 -> 2.3.3
Date: Fri, 24 Aug 2018 01:24:32 +0000
Message-ID: <45530.c415622217@nixpkgs.nixlore.dev>
In-Reply-To: <45530@nixpkgs.nixlore.dev>
References: <45530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45530#issuecomment-415622217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45530&attempt_id=084e9c93-6bc2-4251-a066-e11ccab90bdf)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fakd8mjrxp1lip2kp0qpagd3ylz1r0p0-python-2.7.15/bin/python"
/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/bin/xpra_udev_product_version: interpreter directive changed from "/bin/bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/bin/xpra_Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3...
wrapping `/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/bin/xpra_signal_listener'...
wrapping `/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/bin/xpra_browser'...
wrapping `/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/bin/.xpra-wrapped'...
wrapping `/nix/store/mhwp7fnwbyhrvqsw8ahs3a2gy0ql6fn0-xpra-2.3.3/bin/xpra_launcher'...
running install tests
```
