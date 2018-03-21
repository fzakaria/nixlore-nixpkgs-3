From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_tools_versioned: 5.0.1 -> 5.1
Date: Wed, 21 Mar 2018 05:13:21 +0000
Message-ID: <37531.c374835703@nixpkgs.nixlore.dev>
In-Reply-To: <37531@nixpkgs.nixlore.dev>
References: <37531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37531#issuecomment-374835703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37531&attempt_id=70d863b8-1154-43b0-90cf-68c9b651cb64)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/bin/refmt
shrinking /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/bin/refmttype
shrinking /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/lib/ocaml/4.05.0/site-lib/reason/rtop/reason.rtop.cmxs
shrinking /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/lib/ocaml/4.05.0/site-lib/reason/easy_format/reason.easy_format.cmxs
shrinking /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/lib/ocaml/4.05.0/site-lib/reason/reason.cmxs
patching script interpreter paths in /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4
/nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/bxa22xwv15fvqyjia5s12dzw6gabbg2k-ocaml-4.05.0/bin/ocaml"
checking for references to /build in /nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4...
/nix/store/rijp5jb532lpza1pwn0aynzg7zmzy8r9-ocaml-reason-3.0.4
```
