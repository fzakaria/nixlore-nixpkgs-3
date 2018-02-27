From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cohttp: 1.0.0 -> 1.0.2
Date: Tue, 27 Feb 2018 16:29:34 +0000
Message-ID: <35465.c368938277@nixpkgs.nixlore.dev>
In-Reply-To: <35465@nixpkgs.nixlore.dev>
References: <35465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35465#issuecomment-368938277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35465&attempt_id=766e9339-23b7-42a5-bbfa-381c3ad1c839)

Partial log (click to expand)
```
cannot build derivation '/nix/store/vd9w8s8hsfx7xr6f0lzds101yhl49x1n-ocaml4.04.2-ppx_optcomp-0.9.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cxnprf6ixq1svp9ai7l6lc1qycpsxp2k-ocaml4.04.2-ppx_driver-0.9.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qk2cbnyprqi50h1rnpcbj32xsv33ng3p-ocaml4.04.2-fieldslib-0.9.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jxiswcjp91sqjglwvmhdkbppkiv6mwpk-ocaml4.04.2-ppx_metaquot-0.9.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xix9mhwjba2y2pnm5sal4k1nsa7v3749-ocaml4.04.2-ppx_type_conv-0.9.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fj6m3gpjqxss208azjki3svg6d6a6wlb-ocaml4.04.2-ppx_fields_conv-0.9.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/iy846brb6safkz3z1xklwqwwld0lc81c-ocaml4.04.2-ppx_sexp_conv-0.9.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/89i6n3wy45vws81h8300l323jb55gabm-ocaml4.04.2-uri-1.9.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5xydxw2q0aprxjj3z6s8m3100ar3an0f-ocaml4.04.2-cohttp-1.0.2.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5xydxw2q0aprxjj3z6s8m3100ar3an0f-ocaml4.04.2-cohttp-1.0.2.drv' failed
```
