From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sat, 03 Mar 2018 04:23:05 +0000
Message-ID: <35513.c370116593@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-370116593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=d375de3a-7a54-4bbb-8591-8b80ede5ba9e)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/vpkf75gq641aq72rin4v9ks1z05grdh0-epiphany-3.26.4.drv’: 19 dependencies couldn't be built
cannot build derivation ‘/nix/store/cvsfqa65n9wb6n8rs8r1zbcblpgnxh1s-gnome-online-accounts-3.26.2.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/6fxmvizi177vwsywl0d1jdxsiqbibjh3-gnome-control-center-3.26.2.drv’: 31 dependencies couldn't be built
cannot build derivation ‘/nix/store/d0adaqkc1ib66zhwlq3jixd4fa550qj3-libgdata-0.17.9.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/4h6pbhl9rlgp7p4vpsiljjwj7dnxxnjz-evolution-data-server-3.26.3.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/i6zrychprmh08a0rrdjifispqdv57mgq-gnome-shell-3.26.2.drv’: 39 dependencies couldn't be built
cannot build derivation ‘/nix/store/hs158vaf0gzaaz1s5aza89j6dkw7mlni-tracker-miners-2.0.3.drv’: 13 dependencies couldn't be built
cannot build derivation ‘/nix/store/6ilimgz78b1bm3rdqx249s8g5psab8sl-nautilus-3.26.2.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/7dm1aazbppsphv6qnb11bdxp8b3gk576-deja-dup-36.3.drv’: 12 dependencies couldn't be built
error: build of ‘/nix/store/7dm1aazbppsphv6qnb11bdxp8b3gk576-deja-dup-36.3.drv’, ‘/nix/store/i6zrychprmh08a0rrdjifispqdv57mgq-gnome-shell-3.26.2.drv’, ‘/nix/store/vpkf75gq641aq72rin4v9ks1z05grdh0-epiphany-3.26.4.drv’ failed
```
