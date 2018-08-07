From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: 3.0.4 -> 3.3.2
Date: Tue, 07 Aug 2018 07:01:32 +0000
Message-ID: <44593.c410954908@nixpkgs.nixlore.dev>
In-Reply-To: <44593@nixpkgs.nixlore.dev>
References: <44593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44593#issuecomment-410954908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44593&attempt_id=306b09be-5dba-42a7-8f05-53d6a9568eab)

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
builder for '/nix/store/95i4rfv9a05pr1867apgqx9jzvljls2d-opam-1.2.2.drv' failed with exit code 2
cannot build derivation '/nix/store/b8wr53yiqmrswf6y51bvgxr40nv4p21f-ocaml-reason-3.3.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b8wr53yiqmrswf6y51bvgxr40nv4p21f-ocaml-reason-3.3.2.drv' failed
```
