From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.0.9 -> 2018-11-04
Date: Sat, 10 Nov 2018 11:01:43 +0000
Message-ID: <49860.c437575881@nixpkgs.nixlore.dev>
In-Reply-To: <49860@nixpkgs.nixlore.dev>
References: <49860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49860#issuecomment-437575881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49860&attempt_id=99547493-6646-48cd-9ee6-08eb4d5ec8e4)

Attempted: graphicsmagick

Partial log (click to expand)
```
cannot build derivation '/nix/store/8y1xarz84imwanqk3k8vghdwfrp4pjln-absolute_gir_path.patch.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ibfahkfyw95wwl7pdv6vvjs94y1w6h8g-harfbuzz-2.1.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ccijrmks3l6pn8gnf188wkckz5zfmqwk-mesa-noglu-18.2.4.drv': 31 dependencies couldn't be built
cannot build derivation '/nix/store/v20nx6gf9k8j9jb19xl9f57797r66ip4-gobject-introspection-1.56.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/a09c2bqqb1drb18n1a60yw2kyq6hvq8x-libGL-1.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0c16hab08mml05syqc89c5ixq2kgxkxx-libdevil-1.7.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/7i8pd0qphriwpappra6j8imxyz25w380-pango-1.42.4.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/pga20lhdbhz14rz11jz83fm638pb3pgm-graphviz-2.40.1.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/39kpa0lhaqvzbifkwi0c3qkkxnb0snm0-graphicsmagick-1.3.30.drv': 12 dependencies couldn't be built
error: build of '/nix/store/39kpa0lhaqvzbifkwi0c3qkkxnb0snm0-graphicsmagick-1.3.30.drv' failed
```
