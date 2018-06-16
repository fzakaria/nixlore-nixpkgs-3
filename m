From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: init at 0.9.514
Date: Sat, 16 Jun 2018 02:54:43 +0000
Message-ID: <42083.c397781592@nixpkgs.nixlore.dev>
In-Reply-To: <42083@nixpkgs.nixlore.dev>
References: <42083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42083#issuecomment-397781592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42083&attempt_id=4029efb2-5d1e-438c-a039-0ce119b655e4)

Attempted: lollypop

Partial log (click to expand)
```
building of '/nix/store/zy7z9icamk3ynj4kzmr7w4hcramnrc5r-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ab5mqqi0xqz8vkb159b97463gqvi8zgx-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/81izgx43blpk005xpd6l1ss0m5ii0165-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ffnb3j3px0g6csx5l998y14789c0fij3-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/haqqw7rxyrkfsxmfgmm0ncjpjn1g1af4-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qv634l9x5c268q7wg4kl8l26cx1arg3n-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bg03krhz56a7jms8xzsy1jhmb8f9j0wl-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c19iqr6a3y4cg3ag10c24905sac28bwm-easytag-2.4.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bdng1n5bm0z4idhvj6ybh9jl8yw9i0lw-lollypop-0.9.514.drv': 3 dependencies couldn't be built
error: build of '/nix/store/bdng1n5bm0z4idhvj6ybh9jl8yw9i0lw-lollypop-0.9.514.drv' failed
```
