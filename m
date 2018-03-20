From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXfixes: 5.0.2 -> 5.0.3
Date: Tue, 20 Mar 2018 22:54:04 +0000
Message-ID: <37488.c374784776@nixpkgs.nixlore.dev>
In-Reply-To: <37488@nixpkgs.nixlore.dev>
References: <37488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37488#issuecomment-374784776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37488&attempt_id=854e39af-67f6-45d6-bab8-7f0215ec690a)

Attempted: xorg.libXfixes

Partial log (click to expand)
```
cannot build derivation '/nix/store/p2qzbhmk4xpdh0glf3687l2nhglcpj34-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cgvjp9hdpdgvb45nv0b0jln6s2l19iaa-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7vqqaz433ihsp9w3w5rxq78ish5xgkl8-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/az8birb3i5pqx6fbjx5zhzic52blrbh7-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vzcy9fxpkmlhig58p1wai93avc4zyhj5-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fwzny38d0jc1cadqmk1jqrh4jc2n3zxy-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5sm812irvlyb4ihfijpgj9yqv3p3n3sq-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xyipriph2kz63jcww8wy6h3s3zqh0hyh-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/91w7a1a9vyappabj6bq22g4pmcs2v46z-libXfixes-5.0.3.drv': 8 dependencies couldn't be built
error: build of '/nix/store/91w7a1a9vyappabj6bq22g4pmcs2v46z-libXfixes-5.0.3.drv' failed
```
