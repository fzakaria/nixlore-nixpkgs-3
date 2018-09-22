From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/weechat: backport to 18.09
Date: Sat, 22 Sep 2018 20:25:50 +0000
Message-ID: <46861.c423770917@nixpkgs.nixlore.dev>
In-Reply-To: <46861@nixpkgs.nixlore.dev>
References: <46861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46861#issuecomment-423770917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46861&attempt_id=b9efb7d1-c8e6-4cb0-9c18-ff65cc2dda1c)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlfqrprj8nz9zw1m71hb2pllhh1fcx9q-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/vlfqrprj8nz9zw1m71hb2pllhh1fcx9q-weechat-2.2-python
checking for references to /build in /nix/store/vlfqrprj8nz9zw1m71hb2pllhh1fcx9q-weechat-2.2-python...
building '/nix/store/wfqvzyjqcv9prxnlclyw1zprrb0x7qb5-weechat-plugins.drv'...
building '/nix/store/xj7w4z9ldg4p5b211249na0231100wh4-weechat-headless.drv'...
building '/nix/store/f3z77mwrsdscywfrxwhsyc18w4qhxvqg-weechat.drv'...
building '/nix/store/hpvlny1q8hd3br6df0kl9rywhzzkg4pf-weechat-bin-env-2.2.drv'...
created 2 symlinks in user environment
/nix/store/6cfp0kmxpfb7qv4dqxwxscy5h50gr1k4-weechat-bin-env-2.2
```
