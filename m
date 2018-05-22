From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Freeciv: enable on darwin
Date: Tue, 22 May 2018 01:24:59 +0000
Message-ID: <40904.c390833445@nixpkgs.nixlore.dev>
In-Reply-To: <40904@nixpkgs.nixlore.dev>
References: <40904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40904#issuecomment-390833445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40904&attempt_id=1ac12b58-ed21-4fc4-b859-255f54cd698b)

Attempted: autojump, enet, freeciv, gtk2, nvidia-texture-tools, sfml, spidermonkey_38, wireguard-go

Partial log (click to expand)
```
cannot build derivation '/nix/store/a5r4iy01m09y40cgwhsq84s6x26vlmj9-sysctl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3kac5yg42qsr9wqlrvibk28lhkssvl5n-procps-compat.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/chh3g2jsh5bc7mkgwwzy6izw61vb8hi0-smpeg-svn390.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/agbkz14kw1gy7vmiabnf14b8rc8090cm-SDL_mixer-1.2.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9chbllrq5rp0hgrmfbw0m711r0d92lvj-go-1.10.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6bp56rkf27sc9ylsylxdi615xa0cgx43-parallel-20180422.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/smppixsqhr84ksg17dcw4q88k69yfhyl-freeciv-2.5.11.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bh8x1z3yc72vcwbv6spriq44y56bj5q3-govers-20150109-3b5f175.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hrr9m7274y0dcbjwrssf7r8byjry9gp5-wireguard-go-0.0.20180519.drv': 3 dependencies couldn't be built
error: build of '/nix/store/f1ym3vq42f1n1r37fm227xynfqn1d8sx-sfml-2.5.0.drv', '/nix/store/hrr9m7274y0dcbjwrssf7r8byjry9gp5-wireguard-go-0.0.20180519.drv', '/nix/store/m97hrxydms8xxwb53xxy4ybn16pnyjgp-nvidia-texture-tools-2.1.0.drv', '/nix/store/smppixsqhr84ksg17dcw4q88k69yfhyl-freeciv-2.5.11.drv', '/nix/store/v6g8mfi13x088f09adkbpyrw2ywhr9qx-gtk+-2.24.32.drv' failed
```
