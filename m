From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Fri, 24 Aug 2018 11:46:53 +0000
Message-ID: <45566.c415735508@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-415735508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45566&attempt_id=23efc8e9-6c37-47d7-8397-06b3ed88741a)

Attempted: reason

Partial log (click to expand)
```
make[3]: *** [../OCamlMakefile:792: byte-code-library] Error 2
make[3]: Leaving directory '/build/opam-1.2.2/src_ext'
make[2]: *** [../OCamlMakefile:1227: subproj_extlib] Error 2
make[2]: Leaving directory '/build/opam-1.2.2/src_ext'
make[1]: *** [Makefile:39: build] Error 2
make[1]: Leaving directory '/build/opam-1.2.2/src_ext'
make: *** [Makefile:29: lib-ext] Error 2
builder for '/nix/store/64jbf424i0rk6jfxr1bs7kwbk0n3mgl4-opam-1.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/jjqa1nibbycq8vhpnbs712v5fqb7718a-ocaml-reason-3.3.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jjqa1nibbycq8vhpnbs712v5fqb7718a-ocaml-reason-3.3.3.drv' failed
```
