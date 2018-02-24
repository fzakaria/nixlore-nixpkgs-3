From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ctypes: 0.11.5 -> 0.13.1
Date: Sat, 24 Feb 2018 08:56:36 +0000
Message-ID: <35418.c368212892@nixpkgs.nixlore.dev>
In-Reply-To: <35418@nixpkgs.nixlore.dev>
References: <35418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35418#issuecomment-368212892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35418&attempt_id=67ce6238-e564-4811-9d20-7ab6f08cdd28)

Partial log (click to expand)
```
critparser_impl.y:93:15: error: 'union YYMINORTYPE' has no member named 'yy'; did you mean 'yy0'?
make[2]: *** [libcudf/CMakeFiles/cudf-lib.dir/build.make:196: libcudf/CMakeFiles/cudf-lib.dir/src/critparser_impl.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: libcudf/CMakeFiles/cudf-lib.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/rapbhqk9v93zwd8gs40swl2pjxwkacnw-aspcud-1.9.1.drv' failed with exit code 2
cannot build derivation '/nix/store/qh40ql71z8ikmng8h29qx1mc2a5fynxb-opam-1.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v6h3a0w39s7jnyf4svp909p3837g90ns-ocaml4.04.2-topkg-0.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ls97i5gl9njxm6pv365kvrlz436wil40-ocaml4.04.2-integers-0.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/brlxk5ias8hw08ha37r89a2m95rkwrh6-ocaml-ctypes-0.13.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/brlxk5ias8hw08ha37r89a2m95rkwrh6-ocaml-ctypes-0.13.1.drv' failed
```
