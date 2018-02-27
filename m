From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.41 -> 1.14.42
Date: Tue, 27 Feb 2018 11:18:41 +0000
Message-ID: <35772.c368841484@nixpkgs.nixlore.dev>
In-Reply-To: <35772@nixpkgs.nixlore.dev>
References: <35772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35772#issuecomment-368841484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35772&attempt_id=dadc5c09-9975-495a-b524-ee63affd0703)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/nwvph3brmsqark0y123fdp9jhddikvgy-cmake-3.10.2.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/z3gkig4cja46mykz3vhccvkk767bwd08-jasper-2.0.14.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/zg0h54q81nmcgrm4adplmlh69902i44n-llvm-5.0.1.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/dp9hd9bb29aydrq66r6bdhpvm94g2h9p-mesa-noglu-17.3.5.drv’: 33 dependencies couldn't be built
cannot build derivation ‘/nix/store/6hvn3ag6xgv7h29s1yi5cim51xv1z6f2-cairo-1.14.10.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/gsfqshckr32plnzv05nh2ddrswi5925b-absolute_gir_path.patch.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/61ncsbxdiqj3zldgsdi10yvyjkhiwd95-gobject-introspection-1.54.1.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/53ia2p585q7snynwi4rgkxc12hg4zg9p-gdk-pixbuf-2.36.7.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/ywps1j1yg94yn257119kvzgij66k5pcq-libgsf-1.14.42.drv’: 13 dependencies couldn't be built
error: build of ‘/nix/store/ywps1j1yg94yn257119kvzgij66k5pcq-libgsf-1.14.42.drv’ failed
```
