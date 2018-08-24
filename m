From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.2 -> 2.3.3
Date: Fri, 24 Aug 2018 01:32:23 +0000
Message-ID: <45530.c415623498@nixpkgs.nixlore.dev>
In-Reply-To: <45530@nixpkgs.nixlore.dev>
References: <45530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45530#issuecomment-415623498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45530&attempt_id=dbb93421-c46f-4d73-9fb4-c33658eb04fc)

Attempted: xpra

Partial log (click to expand)
```
/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/lib/xpra/gnome-open: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/lib/xpra/gvfs-open: interpreter directive changed from "/bin/sh" to "/nix/store/9hsgp158m12qi4dsvz6x6dxy5rkiind9-bash-4.4-p23/bin/sh"
/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/lib/xpra/xdg-open: interpreter directive changed from "/usr/bin/env python" to "/nix/store/45d25r4g15j2kmblgyhnd9v03p04fwfg-python-2.7.15/bin/python"
checking for references to /build in /nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3...
wrapping `/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/bin/.xpra-wrapped'...
wrapping `/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/bin/xpra_browser'...
wrapping `/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/bin/xpra_launcher'...
wrapping `/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3/bin/xpra_signal_listener'...
running install tests
/nix/store/5c8xdlmv00c2mzm943ppbpmhd2xw879m-xpra-2.3.3
```
