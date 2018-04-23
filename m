From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eff: 20140928 -> 5.0
Date: Mon, 23 Apr 2018 06:52:18 +0000
Message-ID: <39264.c383472542@nixpkgs.nixlore.dev>
In-Reply-To: <39264@nixpkgs.nixlore.dev>
References: <39264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39264#issuecomment-383472542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39264&attempt_id=206959d5-d192-4201-aa8f-241c4a7a3d97)

Attempted: eff

Partial log (click to expand)
```
cannot build derivation '/nix/store/c1r0z54kykvrxvy26hccdbpzarbfd6x2-ocaml4.05.0-ocaml-migrate-parsetree-1.0.7.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/kmb8y6gal35pfr42c8ssm5vr4na6sfm5-ocaml4.05.0-topkg-0.9.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3m87k6lw68yrwj0iszx5gmsby6p42ijz-ocaml4.05.0-uchar-0.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xd05f4fy608bk2dmxpvs3z679iani8bm-ocaml-cmdliner-1.0.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zicm2y0m5gl151p63qv4w8ndryyy6l3d-ocaml-ppx_tools_versioned-5.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/rikv8lv2ln4dhxxmcfkhks5h1b16b7a8-ocaml4.05.0-yojson-1.4.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/iq1ibing1scpfsaw7j2zh92whslk9b4f-js_of_ocaml-compiler-3.1.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h32vrfmam1dak3iy5qsq8lhn4qskkcih-js_of_ocaml-3.1.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/y2a5r1lrjl468bngl8aw1b2g1n92rr1l-eff-5.0.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y2a5r1lrjl468bngl8aw1b2g1n92rr1l-eff-5.0.drv' failed
```
