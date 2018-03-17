From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.93.0.1 -> 3.93.0.174
Date: Sat, 17 Mar 2018 18:02:52 +0000
Message-ID: <37257.c373940373@nixpkgs.nixlore.dev>
In-Reply-To: <37257@nixpkgs.nixlore.dev>
References: <37257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37257#issuecomment-373940373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37257&attempt_id=c894c0dc-a8d3-480d-9d3b-1d993a8b3aba)

Attempted: adapta-gtk-theme

Partial log (click to expand)
```
/nix/store/a1dqi5bciacz0lm3qyzhz6kh1dg8vkhg-ibus-1.5.17/bin/.ibus-setup-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a1dqi5bciacz0lm3qyzhz6kh1dg8vkhg-ibus-1.5.17...
cannot build derivation '/nix/store/92q1arqwmwhr25ypbymc0a23vnyfss15-inkscape-0.92.3.drv': 1 dependencies couldn't be built
running install tests
IBus 1.5.17
cannot build derivation '/nix/store/9yj18wlw4sdk1q6k50rcwzq8gp1iv8l5-gnome-settings-daemon-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mvlv18wcr75sj2nfcmvb2lac590si569-gnome-control-center-3.26.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sqdkgwslcza47x6zw1dbml3d3hd9kqps-gnome-shell-3.26.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/4wcqlc5wk8g8i39zf3b0i572mfvmzf73-adapta-gtk-theme-3.93.0.174.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4wcqlc5wk8g8i39zf3b0i572mfvmzf73-adapta-gtk-theme-3.93.0.174.drv' failed
```
