From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.1 -> 2.3.2
Date: Tue, 03 Jul 2018 20:58:59 +0000
Message-ID: <42941.c402290102@nixpkgs.nixlore.dev>
In-Reply-To: <42941@nixpkgs.nixlore.dev>
References: <42941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42941#issuecomment-402290102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42941&attempt_id=70cd2906-476f-4d32-a5ec-c8a9a1e89610)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python"
/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/bin/xpra_Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/bin/xpra_udev_product_version: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2...
wrapping `/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/bin/xpra_browser'...
wrapping `/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/bin/xpra_launcher'...
wrapping `/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/bin/xpra_signal_listener'...
wrapping `/nix/store/byrhwar78wb1mgp3im4bbac60if4m2dg-xpra-2.3.2/bin/.xpra-wrapped'...
running install tests
```
