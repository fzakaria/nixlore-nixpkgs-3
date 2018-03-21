From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraGtk3: 2.1.3 -> 2.2.5
Date: Wed, 21 Mar 2018 17:29:06 +0000
Message-ID: <37586.c375028760@nixpkgs.nixlore.dev>
In-Reply-To: <37586@nixpkgs.nixlore.dev>
References: <37586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37586#issuecomment-375028760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37586&attempt_id=627f07ee-a428-4980-aa10-bb04e641eb9f)

Attempted: xpraGtk3

Partial log (click to expand)
```
/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/bin/udev_product_version: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/bin/xpra_Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/143hazf8s5236kvprxlrgw9fdgzkrg0v-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5...
wrapping `/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/bin/.xpra-wrapped'...
wrapping `/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/bin/xpra_browser'...
wrapping `/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/bin/xpra_launcher'...
wrapping `/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5/bin/xpra_signal_listener'...
running install tests
/nix/store/yvb0viyzfyyvyffdaksxdlfrvqcicy3s-xpra-2.2.5
```
