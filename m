From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-22 -> 7.0.7-27
Date: Thu, 22 Mar 2018 20:19:43 +0000
Message-ID: <37650.c375443739@nixpkgs.nixlore.dev>
In-Reply-To: <37650@nixpkgs.nixlore.dev>
References: <37650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37650#issuecomment-375443739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37650&attempt_id=f0f179fd-e8d3-40dc-8935-bfd433263fe9)

Attempted: imagemagick7

Partial log (click to expand)
```
cannot build derivation '/nix/store/66a9jr5izdrh0s47k5cbb2jp94hl2zgi-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lsnnhyjx8b9n7mypchh9wfwfgdsah78r-texlive-combined-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jwf2sc9j5mdyqkbbr8dgjzb50ibfidlr-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bp2mql463d9npd1y3zccjldfb6lx6ij0-gtk-doc-1.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gyi8v2wkmjg20bv7dd5fk6vv17qzq14a-gdk-pixbuf-2.36.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m6sdv3rf8kywmb4yz9qhxzwlhcl6v1qh-libgsf-1.14.42.drv': 1 dependencies couldn't be built
copying path '/nix/store/z202f15vfyvl20yy5j9084xvnkghg0ps-cargo-0.24.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/1jmg2mghlrywnz4byf8i90vnydsbyiw7-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5ijpdiyfi1gmhrq232nk8ni5yk4fxjqb-imagemagick-7.0.7-27.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5ijpdiyfi1gmhrq232nk8ni5yk4fxjqb-imagemagick-7.0.7-27.drv' failed
```
