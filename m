From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 0.5.1 -> 1.0.0
Date: Tue, 26 Jun 2018 18:34:37 +0000
Message-ID: <42624.c400418710@nixpkgs.nixlore.dev>
In-Reply-To: <42624@nixpkgs.nixlore.dev>
References: <42624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42624#issuecomment-400418710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42624&attempt_id=b0b95930-f062-4999-ba52-609fc5aedb19)

Attempted: dwm-status

Partial log (click to expand)
```
To use vendored sources, add this to your .cargo/config for this project:

[source.crates-io]
replace-with = "vendored-sources"

[source.vendored-sources]
directory = "/build/source/vendor"
fixed-output derivation produced path '/nix/store/qdya4aplq7f4msfh1gzbfsk5k3srl43c-dwm-status-1.0.0-vendor' with sha256 hash '13ibcbk8shfajk200d8v2p6y3zfrz5dlvxqfw1zsm630s5dmy6qx' instead of the expected hash '0qr999hwrqn7a4n4kvbrpli7shxp9jchj8csxzsw951qmzq32qwv'
cannot build derivation '/nix/store/adgaxy1qcbskhlrwj9a6901fq4kxaiz9-dwm-status-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/adgaxy1qcbskhlrwj9a6901fq4kxaiz9-dwm-status-1.0.0.drv' failed
```
