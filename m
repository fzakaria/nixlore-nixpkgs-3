From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_data: 0.4.8 -> 0.4.9
Date: Thu, 26 Apr 2018 15:12:21 +0000
Message-ID: <39527.c384677412@nixpkgs.nixlore.dev>
In-Reply-To: <39527@nixpkgs.nixlore.dev>
References: <39527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39527#issuecomment-384677412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39527&attempt_id=b6a48787-17c5-44c3-abf4-8e504ae6acf7)

Attempted: poppler_data

Partial log (click to expand)
```
cannot build derivation '/nix/store/kvqnfk44ikkj25rzmddql9wgskcczxkb-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pb76j3cc5x80jvs05iwk5aj8giq4w7ci-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/q6fsralay9zjpdqdfkrvdd000q5alpyp-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/59fschj228qhgn98ah5lmxfknbgdy2j0-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2dq97qn1a9cwlaiqngb40mqsf6d077x4-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/va4h9q8ybxivajp02zy9gw5hsinnxmsf-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6syzla8j8i93y9ma8qwz1gw8kdzv8hhm-libuv-1.20.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fh1776wh6pnhhn9skj8zlvcqfsm8fq76-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/xxjzpkxibmvr4752nxzgami2d86g3raf-poppler-data-0.4.9.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xxjzpkxibmvr4752nxzgami2d86g3raf-poppler-data-0.4.9.drv' failed
```
