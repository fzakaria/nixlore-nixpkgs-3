From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 20171101 (Sulfur) -> 20180502 (Chlorine)
Date: Wed, 22 Aug 2018 09:17:44 +0000
Message-ID: <45455.c414968300@nixpkgs.nixlore.dev>
In-Reply-To: <45455@nixpkgs.nixlore.dev>
References: <45455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45455#issuecomment-414968300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45455&attempt_id=09c6cd0c-78ea-4d3c-ae7d-284756420925)

Attempted: framac

Partial log (click to expand)
```
ocamlc.opt -c -annot -absname -bin-annot -short-paths -strict-sequence -g -I /nix/store/pxlvz38a6rrifg3kf9sfqhnl35alv122-zarith-1.7/lib/ocaml/4.06.1/site-lib/zarith -I /nix/store/0hqldzgpf94yqwwkza47qnxi15aa594n-lablgtk-2.18.6/lib/ocaml/4.06.1/site-lib/lablgtk2 -I +threads  -I /nix/store/26c5rwr69b259g3rsba6l49vfj9kf47f-camlzip-1.07/lib/ocaml/4.06.1/site-lib/camlzip/../zip -I /nix/store/y0iah3rkm1rq4cigjrhn87rkairi9mcr-ocaml4.06.1-ocplib-simplex-0.3/lib/ocaml/4.06.1/site-lib/ocplib-simplex -I src/util -I src/structures -I src/theories -I src/instances -I src/sat -I src/preprocess -I src/parsing -I src/gui -I src/main -I non-free/plugins/common -I non-free/plugins/satML -I non-free/plugins/profiler -I non-free/plugins/fm-simplex src/util/lists.mli
ocamlopt.opt -c -annot -absname -bin-annot -short-paths -strict-sequence -g -inline 100 -I /nix/store/pxlvz38a6rrifg3kf9sfqhnl35alv122-zarith-1.7/lib/ocaml/4.06.1/site-lib/zarith -I /nix/store/0hqldzgpf94yqwwkza47qnxi15aa594n-lablgtk-2.18.6/lib/ocaml/4.06.1/site-lib/lablgtk2 -I +threads  -I /nix/store/26c5rwr69b259g3rsba6l49vfj9kf47f-camlzip-1.07/lib/ocaml/4.06.1/site-lib/camlzip/../zip -I /nix/store/y0iah3rkm1rq4cigjrhn87rkairi9mcr-ocaml4.06.1-ocplib-simplex-0.3/lib/ocaml/4.06.1/site-lib/ocplib-simplex -I src/util -I src/structures -I src/theories -I src/instances -I src/sat -I src/preprocess -I src/parsing -I src/gui -I src/main -I non-free/plugins/common -I non-free/plugins/satML -I non-free/plugins/profiler -I non-free/plugins/fm-simplex src/util/lists.ml
ocamlc.opt -c -annot -absname -bin-annot -short-paths -strict-sequence -g -I /nix/store/pxlvz38a6rrifg3kf9sfqhnl35alv122-zarith-1.7/lib/ocaml/4.06.1/site-lib/zarith -I /nix/store/0hqldzgpf94yqwwkza47qnxi15aa594n-lablgtk-2.18.6/lib/ocaml/4.06.1/site-lib/lablgtk2 -I +threads  -I /nix/store/26c5rwr69b259g3rsba6l49vfj9kf47f-camlzip-1.07/lib/ocaml/4.06.1/site-lib/camlzip/../zip -I /nix/store/y0iah3rkm1rq4cigjrhn87rkairi9mcr-ocaml4.06.1-ocplib-simplex-0.3/lib/ocaml/4.06.1/site-lib/ocplib-simplex -I src/util -I src/structures -I src/theories -I src/instances -I src/sat -I src/preprocess -I src/parsing -I src/gui -I src/main -I non-free/plugins/common -I non-free/plugins/satML -I non-free/plugins/profiler -I non-free/plugins/fm-simplex src/util/numbersInterface.mli
ocamlc.opt -c -annot -absname -bin-annot -short-paths -strict-sequence -g -I /nix/store/pxlvz38a6rrifg3kf9sfqhnl35alv122-zarith-1.7/lib/ocaml/4.06.1/site-lib/zarith -I /nix/store/0hqldzgpf94yqwwkza47qnxi15aa594n-lablgtk-2.18.6/lib/ocaml/4.06.1/site-lib/lablgtk2 -I +threads  -I /nix/store/26c5rwr69b259g3rsba6l49vfj9kf47f-camlzip-1.07/lib/ocaml/4.06.1/site-lib/camlzip/../zip -I /nix/store/y0iah3rkm1rq4cigjrhn87rkairi9mcr-ocaml4.06.1-ocplib-simplex-0.3/lib/ocaml/4.06.1/site-lib/ocplib-simplex -I src/util -I src/structures -I src/theories -I src/instances -I src/sat -I src/preprocess -I src/parsing -I src/gui -I src/main -I non-free/plugins/common -I non-free/plugins/satML -I non-free/plugins/profiler -I non-free/plugins/fm-simplex src/util/numsNumbers.mli
File "/build/alt-ergo-1.30/src/util/numsNumbers.mli", line 24, characters 47-62:
Error: Unbound module Big_int
make: *** [Makefile.users:225: src/util/numsNumbers.cmi] Error 2
builder for '/nix/store/dp1zn5n2xiy9128zfrh9qa86imp8yhfp-alt-ergo-1.30.drv' failed with exit code 2
cannot build derivation '/nix/store/32svqy6ibva9xwgravvpzck2kaf49l7w-frama-c-20180502.drv': 3 dependencies couldn't be built
error: build of '/nix/store/32svqy6ibva9xwgravvpzck2kaf49l7w-frama-c-20180502.drv' failed
```
