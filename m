From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.linenoise: init at 1.1.0
Date: Tue, 05 Jun 2018 18:26:49 +0000
Message-ID: <41489.c394812622@nixpkgs.nixlore.dev>
In-Reply-To: <41489@nixpkgs.nixlore.dev>
References: <41489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41489#issuecomment-394812622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41489&attempt_id=43b5562c-b309-42a6-b6ad-79eccbab3d66)

Attempted: ocamlPackages.linenoise

Partial log (click to expand)
```
make[3]: Leaving directory '/build/opam-1.2.2/src_ext'
make[2]: *** [../OCamlMakefile:1227: subproj_extlib] Error 2
make[2]: Leaving directory '/build/opam-1.2.2/src_ext'
make[1]: *** [Makefile:39: build] Error 2
make[1]: Leaving directory '/build/opam-1.2.2/src_ext'
make: *** [Makefile:29: lib-ext] Error 2
builder for '/nix/store/0f5iqrpn5vw3i7lph5vbgvp0m0ks29zb-opam-1.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/sfanbww8rlxid5gj2p5hvpisnianwa29-jbuilder-1.0+beta20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hb4ykibhijvrj030nmg0cvljqxcnx497-ocaml4.06.1-linenoise-1.1.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/hb4ykibhijvrj030nmg0cvljqxcnx497-ocaml4.06.1-linenoise-1.1.0.drv' failed
```
