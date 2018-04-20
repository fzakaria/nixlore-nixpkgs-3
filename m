From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.2.5 -> 2.2.6
Date: Fri, 20 Apr 2018 05:00:27 +0000
Message-ID: <39183.c382976828@nixpkgs.nixlore.dev>
In-Reply-To: <39183@nixpkgs.nixlore.dev>
References: <39183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39183#issuecomment-382976828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39183&attempt_id=80684153-99b1-4b46-8c71-960ea0631bc6)

Attempted: xpra

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6
/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/bin/udev_product_version: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/bin/xpra_Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6...
wrapping `/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/bin/xpra_signal_listener'...
wrapping `/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/bin/xpra_browser'...
wrapping `/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/bin/xpra_launcher'...
wrapping `/nix/store/vjli0bhdd1ilyyzimijl7clw6d10xyn6-xpra-2.2.6/bin/.xpra-wrapped'...
running install tests
```
