From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 0.5.1 -> 1.0.0
Date: Tue, 26 Jun 2018 18:14:13 +0000
Message-ID: <42624.c400412289@nixpkgs.nixlore.dev>
In-Reply-To: <42624@nixpkgs.nixlore.dev>
References: <42624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42624#issuecomment-400412289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42624&attempt_id=30427816-a9e9-43e0-9b3f-f512d43de264)

Attempted: dwm-status

Partial log (click to expand)
```
To use vendored sources, add this to your .cargo/config for this project:

[source.crates-io]
replace-with = "vendored-sources"

[source.vendored-sources]
directory = "/build/source/vendor"
fixed-output derivation produced path '/nix/store/qdya4aplq7f4msfh1gzbfsk5k3srl43c-dwm-status-1.0.0-vendor' with sha256 hash '13ibcbk8shfajk200d8v2p6y3zfrz5dlvxqfw1zsm630s5dmy6qx' instead of the expected hash '0qr999hwrqn7a4n4kvbrpli7shxp9jchj8csxzsw951qmzq32qwv'
cannot build derivation '/nix/store/w3xxfai2vsgy3g0p1i9p594lv2whlgb5-dwm-status-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w3xxfai2vsgy3g0p1i9p594lv2whlgb5-dwm-status-1.0.0.drv' failed
```
