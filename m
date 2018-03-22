From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 22 Mar 2018 23:28:54 +0000
Message-ID: <37012.c375490801@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-375490801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=c03b1325-c0ec-4406-9d2a-a66f682c4db2)

Attempted: girara, irssi, harfbuzz

Partial log (click to expand)
```
cannot build derivation '/nix/store/dsjl4xdgq39163vzdk49nx5d00iqx64y-pango-1.40.14.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ra95z404gk4spk6jlcm0iqv9xlykpg6h-texlive-core-big.bin-2017.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/yf927lmadvirrvxvkv3nysa0hs29q2fd-at-spi2-atk-2.26.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/vszbldjrdihn8bzr4jvypqg69axznhxj-texlive-combined-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ihjdpdpaxjd8ijqfysa9sg4pxl9ic75x-dblatex-0.3.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/v29vlsbrlzsf186fix1jvqfdw2wqfmxb-gtk-doc-1.27.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/m737ja6i3842dyj16jqwk8v2d1hhm22p-gdk-pixbuf-2.36.11.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/cak9w9zbiasnd26pq4fd5w75w1ymgcw0-gtk+3-3.22.29.drv': 31 dependencies couldn't be built
cannot build derivation '/nix/store/86dm49mpj4168jpzx7sakwc6pddc698q-girara-0.2.8.drv': 7 dependencies couldn't be built
error: build of '/nix/store/86dm49mpj4168jpzx7sakwc6pddc698q-girara-0.2.8.drv', '/nix/store/c8pgi55v9kaqmazik9kg80jljn3abqnf-irssi-1.1.1.drv', '/nix/store/dj4lhclk80gjgn1hf858l4rs8qv3fwik-harfbuzz-1.7.5.drv' failed
```
