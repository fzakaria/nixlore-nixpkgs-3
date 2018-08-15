From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atd: 1.12.0 -> 2.0.0
Date: Wed, 15 Aug 2018 08:29:40 +0000
Message-ID: <45046.c413130007@nixpkgs.nixlore.dev>
In-Reply-To: <45046@nixpkgs.nixlore.dev>
References: <45046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45046#issuecomment-413130007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45046&attempt_id=9164ebbc-df59-40fa-94c5-83af099e3468)

Attempted: ocamlPackages.atd

Partial log (click to expand)
```
shrinking /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/lib/ocaml/4.05.0/site-lib/atdgen/atdgen.cmxs
shrinking /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/lib/ocaml/4.05.0/site-lib/atd/atd.cmxs
shrinking /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/lib/ocaml/4.05.0/site-lib/atdgen-runtime/atdgen_runtime.cmxs
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/lib  /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/bin
patching script interpreter paths in /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0
/nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/bin/cppo-json: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0/bin/atdgen-cppo: interpreter directive changed from " /bin/sh -e" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0...
/nix/store/ilny7c85f3hr9pj8kmackk08i0z9d8p6-ocaml4.05.0-atd-2.0.0
```
