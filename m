From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 2.12.0 -> 2.12.1
Date: Wed, 08 Aug 2018 11:44:05 +0000
Message-ID: <44711.c411377500@nixpkgs.nixlore.dev>
In-Reply-To: <44711@nixpkgs.nixlore.dev>
References: <44711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44711#issuecomment-411377500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44711&attempt_id=f5a53fb6-c844-4344-b941-3330b5dac1c2)

Attempted: qemu

Partial log (click to expand)
```
cannot build derivation '/nix/store/1fs5rwaihfbv7444fz1x6lczlg02398d-graphviz-2.40.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rizzn2iig5imq74m3sir88ycvwbl5ppq-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0xzc9y5b2y8sq4glg2ds6b70sf556hp1-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9gagbqr4n85qi4fgpahg44834fnvk8j1-vala-0.40.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f5afd87yxpmdg083kzhgq1nq7g4yj97s-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0fwfkv6rjp5zw6chq4pwa95lkmjvnm9v-gdk-pixbuf-2.36.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6nlzq01pswv2jfhc1yrw93zxrnac6jrz-gtk+3-3.22.30.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/lnvjfm86nabvbbjx6haxlg9hjq2r3581-vte-0.52.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h855qfpnfvvkwz0sibn4n6fivz1zsm65-qemu-2.12.1.drv': 6 dependencies couldn't be built
error: build of '/nix/store/h855qfpnfvvkwz0sibn4n6fivz1zsm65-qemu-2.12.1.drv' failed
```
