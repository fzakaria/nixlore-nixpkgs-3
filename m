From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilv: 0.24.2 -> 0.24.4
Date: Wed, 08 Aug 2018 19:44:33 +0000
Message-ID: <44743.c411528668@nixpkgs.nixlore.dev>
In-Reply-To: <44743@nixpkgs.nixlore.dev>
References: <44743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44743#issuecomment-411528668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44743&attempt_id=e85dc1a1-db94-4233-9e4f-4b8bb8ad3dc4)

Attempted: lilv

Partial log (click to expand)
```
cannot build derivation '/nix/store/68fhlj6wh2wvjirxggscaxll0ld9lx0g-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rizzn2iig5imq74m3sir88ycvwbl5ppq-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0xzc9y5b2y8sq4glg2ds6b70sf556hp1-dblatex-0.3.10.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f5afd87yxpmdg083kzhgq1nq7g4yj97s-gtk-doc-1.28.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0fwfkv6rjp5zw6chq4pwa95lkmjvnm9v-gdk-pixbuf-2.36.12.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lf8dvkkjyk2l86d3g1scxfqdg1fzgqq0-gtk+-2.24.32.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/l314zd6l9m8wly3rcap7yr24wf3hcd3c-lv2-1.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vvhfrdkjq6fci0gj3spgaakwqpzv2mvj-sratom-0.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4xkmy8681x4hl22cwg4lxghxr6rr9xz5-lilv-0.24.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/4xkmy8681x4hl22cwg4lxghxr6rr9xz5-lilv-0.24.4.drv' failed
```
