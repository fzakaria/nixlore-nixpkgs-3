From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gapi_ocaml: minor cleaning
Date: Thu, 31 May 2018 19:18:12 +0000
Message-ID: <41197.c393646575@nixpkgs.nixlore.dev>
In-Reply-To: <41197@nixpkgs.nixlore.dev>
References: <41197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41197#issuecomment-393646575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41197&attempt_id=62d1cfd1-77d4-4966-bf65-0055e5e1d4cb)

Attempted: ocamlPackages.gapi_ocaml, ocamlPackages_4_02.async_ssl, google-drive-ocamlfuse

Partial log (click to expand)
```
cannot build derivation '/nix/store/297vpcp02ps3flzcp49cfxrv0i075abx-ocaml-ppx_jane-113.33.03.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/1582rksf4mqdaba2drmccc3qc65f1j7n-ocaml-core_kernel-113.33.03.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/6w3n21waiqa8mi27xysbb8vhl2lwk8x8-ocaml-async_kernel-113.33.03.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/j3sjqh5an5dfgchhs0j8mmrmx0912mvn-ocaml-core-113.33.03.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/bf94d0jmal4124cazn5cd19w9w2mfppf-ocaml-async_rpc_kernel-113.33.03.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/j31hxxrfpw0q11l6xfky16005p75ym82-ocaml-async_unix-113.33.03.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/rrxfc2pwdl6xbkgy80438s77nddjr7wg-ocaml-async_extra-113.33.03.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/gsbxanfg7vysvv2ckpyk7qbf3pcd8x92-ocaml-async-113.33.03.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/r01c13jscsvk68y0wsjy92baq30z9g0w-ocaml-async_ssl-113.33.07.drv': 14 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3i9z7dbb49as8anj8crvbm9h3l0bg0jj-google-drive-ocamlfuse-0.6.25.drv', '/nix/store/kf92drgzmj4l5mm4ihfxg80l614fjjm3-gapi-ocaml-0.3.6.drv', '/nix/store/r01c13jscsvk68y0wsjy92baq30z9g0w-ocaml-async_ssl-113.33.07.drv' failed
```
