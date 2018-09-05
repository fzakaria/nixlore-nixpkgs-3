From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: implement enableParallelChecking option
Date: Wed, 05 Sep 2018 02:22:12 +0000
Message-ID: <46079.c418578124@nixpkgs.nixlore.dev>
In-Reply-To: <46079@nixpkgs.nixlore.dev>
References: <46079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46079#issuecomment-418578124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46079&attempt_id=99816e80-9d89-4e27-806f-b8e96087a0e0)

Attempted: gettext, stdenv, tor

Partial log (click to expand)
```
cannot build derivation '/nix/store/12wgxvhg417y0i9zwxwzcx1018zjbmwf-python3.6-lxml-4.2.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/a20sfincf5mwi5l130i9rxmbxdk4k5a3-torsocks-2.2.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/imsmjcc80wwdk46hdywqsh1wqgfwp34k-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/0381ch27zgrdr1y53506pcnmaw4q64sp-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gbhwcki1c0d8av5gg7qg3kpr4r8zvski-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/g48bgbfj07cwgxqfph0pnqsza6n9c2fj-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/39d87vy3qdvz135fpvxh3rvmpxznnwh2-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/jhh86cpapcd6vm2vi5mzc4dm343ysxpz-systemd-239.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/rlhwl47dypmbp3l8hr4i4pnmzr6amvf1-tor-0.3.3.9.drv': 9 dependencies couldn't be built
error: build of '/nix/store/ndaakyzvr7ra8k0f49vlh6b64hma3yb2-stdenv-linux.drv', '/nix/store/p15lxp19cr53x2w8fbry06ys6r5z3zl4-gettext-0.19.8.1.drv', '/nix/store/rlhwl47dypmbp3l8hr4i4pnmzr6amvf1-tor-0.3.3.9.drv' failed
```
