From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BAP update to 1.4
Date: Thu, 01 Mar 2018 23:08:54 +0000
Message-ID: <36194.c369763375@nixpkgs.nixlore.dev>
In-Reply-To: <36194@nixpkgs.nixlore.dev>
References: <36194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36194#issuecomment-369763375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36194&attempt_id=8a7d2b90-c9ba-4a84-80aa-9252491dd59b)

Partial log (click to expand)
```
gcc: error: unrecognized command line option '-mpopcnt'
      ocamlc src/core_array_stubs.o (exit 2)
(cd _build/default/src && /nix/store/cxp9dvi975gd71z81hzi65q5gwgkb1h5-ocaml-4.04.2/bin/ocamlc.opt -g -I /nix/store/0g43020hqxwj3lp16hlw7hky13y69zg5-ocaml-ppx_deriving-4.2.1/lib/ocaml/4.04.2/site-lib/ppx_deriving -I /nix/store/23xr0451k58ibf7745ay8s0ja24hpiy5-ocaml4.04.2-jane-street-headers-0.9.0/lib/ocaml/4.04.2/site-lib/jane-street-headers -I /nix/store/386l63cmmkbikmbrj6agzzzn4ll6rj8l-ocaml4.04.2-base-0.9.4/lib/ocaml/4.04.2/site-lib/base -I /nix/store/386l63cmmkbikmbrj6agzzzn4ll6rj8l-ocaml4.04.2-base-0.9.4/lib/ocaml/4.04.2/site-lib/base/caml -I /nix/store/386l63cmmkbikmbrj6agzzzn4ll6rj8l-ocaml4.04.2-base-0.9.4/lib/ocaml/4.04.2/site-lib/base/shadow_stdlib -I /nix/store/3h3c5xd8418lpxq9fmjkbkj2zmhqh324-ocaml4.04.2-bin_prot-0.9.1/lib/ocaml/4.04.2/site-lib/bin_prot -I /nix/store/3h3c5xd8418lpxq9fmjkbkj2zmhqh324-ocaml4.04.2-bin_prot-0.9.1/lib/ocaml/4.04.2/site-lib/bin_prot/shape -I /nix/store/68zzh4cp63938a824dy1j4bbfyqbash9-ocaml4.04.2-sexplib-0.10.0/lib/ocaml/4.04.2/site-lib/sexplib -I /nix/store/68zzh4cp63938a824dy1j4bbfyqbash9-ocaml4.04.2-sexplib-0.10.0/lib/ocaml/4.04.2/site-lib/sexplib/0 -I /nix/store/6965j9rzzhzsla1py1zz37dcnv6kfban-ocaml4.04.2-typerep-0.9.0/lib/ocaml/4.04.2/site-lib/typerep -I /nix/store/7ipyh7y758780qhda83kryw00k0gpjmx-ocaml4.04.2-ppx_hash-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_hash/runtime-lib -I /nix/store/886lg691yvl9bvby0famhc3v28hks6qw-ocaml4.04.2-stdio-0.9.1/lib/ocaml/4.04.2/site-lib/stdio -I /nix/store/9qbzn2r18p05kif7xr7fpfxscznfiph7-ocaml4.04.2-ppx_compare-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_compare/runtime-lib -I /nix/store/bpb5x9mg22kzzk59pz15ck42qp9j4gwg-ocaml4.04.2-variantslib-0.9.0/lib/ocaml/4.04.2/site-lib/variantslib -I /nix/store/cw8ni7dxr0galv1ka4s2ljgpqjh355g7-ocaml4.04.2-ppx_inline_test-0.9.2/lib/ocaml/4.04.2/site-lib/ppx_inline_test/config -I /nix/store/cw8ni7dxr0galv1ka4s2ljgpqjh355g7-ocaml4.04.2-ppx_inline_test-0.9.2/lib/ocaml/4.04.2/site-lib/ppx_inline_test/runtime-lib -I /nix/store/cxp9dvi975gd71z81hzi65q5gwgkb1h5-ocaml-4.04.2/lib/ocaml -I /nix/store/gzh150zfxa449by5rhqlysa23vj9vlva-ocaml4.04.2-result-1.2/lib/ocaml/4.04.2/site-lib/result -I /nix/store/hs4y6cgnzc6y4kkmycznfmln1wsyz2rv-ocaml-findlib-1.7.3/lib/ocaml/4.04.2/site-lib/num -I /nix/store/nm8jlvb5hajayjf9zr0km7h5cvx3aciv-ocaml4.04.2-ppx_assert-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_assert/runtime-lib -I /nix/store/pgx6hqpqdq7gxbw8720ab92fpfn1ahpr-ocaml4.04.2-ppx_bench-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_bench/runtime-lib -I /nix/store/x59022s9nchbpmhb8qn0kfz9jws6882x-ocaml4.04.2-fieldslib-0.9.0/lib/ocaml/4.04.2/site-lib/fieldslib -I /nix/store/zawd2qgym46kynlaajcdmsv6h8gbj4jc-ocaml4.04.2-ppx_expect-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_expect/collector -I /nix/store/zawd2qgym46kynlaajcdmsv6h8gbj4jc-ocaml4.04.2-ppx_expect-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_expect/common -I /nix/store/zawd2qgym46kynlaajcdmsv6h8gbj4jc-ocaml4.04.2-ppx_expect-0.9.0/lib/ocaml/4.04.2/site-lib/ppx_expect/config -I ../base_for_tests/src -ccopt -g -ccopt -D_LARGEFILE64_SOURCE -ccopt -mpopcnt -o core_array_stubs.o core_array_stubs.c)
gcc: error: unrecognized command line option '-mpopcnt'
make: *** [Makefile:5: default] Error 1
builder for '/nix/store/gjv3iv9dx3gpgkj7x9wlzw5zzhkiy5x1-ocaml4.04.2-core_kernel-0.9.0.drv' failed with exit code 2
cannot build derivation '/nix/store/hpmgbnj04zy5bnq9xw74z5lbx20s51fb-ocaml-bap-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ay4zmxwz75cdwbrxaxnv1c7ww4bby6l6-libbap-master-2018-03-01.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4rr7i425zdhqz5d5fnpvjc9jhd56czsf-python2.7-bap-1.3.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4rr7i425zdhqz5d5fnpvjc9jhd56czsf-python2.7-bap-1.3.1.drv', '/nix/store/ay4zmxwz75cdwbrxaxnv1c7ww4bby6l6-libbap-master-2018-03-01.drv', '/nix/store/hpmgbnj04zy5bnq9xw74z5lbx20s51fb-ocaml-bap-1.4.0.drv' failed
```
