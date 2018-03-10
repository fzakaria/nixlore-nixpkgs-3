From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.1.3 -> 2.2.4
Date: Sat, 10 Mar 2018 03:21:05 +0000
Message-ID: <36723.c371998665@nixpkgs.nixlore.dev>
In-Reply-To: <36723@nixpkgs.nixlore.dev>
References: <36723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36723#issuecomment-371998665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36723&attempt_id=ae6fed0b-af69-4a98-bdab-6f3bfd937970)

Partial log (click to expand)
```
/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/bin/xpra_Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/bin/udev_product_version: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/lib/cups/backend/xpraforwarder: interpreter directive changed from "/usr/bin/env python" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python"
checking for references to /build in /nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4...
wrapping `/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/bin/.xpra-wrapped'...
wrapping `/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/bin/xpra_browser'...
wrapping `/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/bin/xpra_launcher'...
wrapping `/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4/bin/xpra_signal_listener'...
running install tests
/nix/store/3imbfkr4rhbsziqdk9cr8ivd98f50hpm-xpra-2.2.4
```
