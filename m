From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Mon, 22 Oct 2018 06:42:43 +0000
Message-ID: <48585.c431752224@nixpkgs.nixlore.dev>
In-Reply-To: <48585@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#issuecomment-431752224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48585&attempt_id=86a850ac-3fa0-4385-b7d2-9547ed9ce687)

Attempted: ocamlPackages.zmq-lwt

Partial log (click to expand)
```
cannot build derivation '/nix/store/kyw4c9d4yhx9636k0qszgy39qj26ndn9-ocaml4.06.1-stdint-0.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j97qld6wcdxy3k70r9558lhywl2jp6bw-opaline-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9hai22f4n7djkknbryc2xkwqyyrqj3nf-dune-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/plhpy77rgh2skqh60zy5gsn68d6hmx4d-cppo-1.6.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zmbzjp6bv4zw8cjbrakplr1sdh3s3d4k-ocaml4.06.1-ocaml-migrate-parsetree-1.0.11.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yj480rjw73mc953mddhhhnlf8pyzkdhb-ocaml4.06.1-zmq-20180726.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0j0nq27r00bzrrgg28pcsbsn57lnlnfn-ocaml4.06.1-ppx_tools_versioned-5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0wm0gwvj66cf9qjc62pzjch6qhhp98lm-ocaml4.06.1-lwt-4.1.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zqf4x2xl1h55br3h39l9av0qpcaaqbii-ocaml4.06.1-zmq-lwt-20180726.drv': 5 dependencies couldn't be built
error: build of '/nix/store/zqf4x2xl1h55br3h39l9av0qpcaaqbii-ocaml4.06.1-zmq-lwt-20180726.drv' failed
```
