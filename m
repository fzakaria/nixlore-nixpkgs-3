From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reason: 3.3.3 -> 3.3.7
Date: Sun, 28 Oct 2018 10:03:17 +0000
Message-ID: <49325.c433691424@nixpkgs.nixlore.dev>
In-Reply-To: <49325@nixpkgs.nixlore.dev>
References: <49325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49325#issuecomment-433691424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49325&attempt_id=b0a8ccbb-8246-45d3-a999-d4ffab7db5ff)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/bin/ocamlmerlin-reason
shrinking /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/rtop/rtop.cmxs
shrinking /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/reason.cmxs
shrinking /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/easy_format/reason.easy_format.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/lib  /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/bin
patching script interpreter paths in /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7
/nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/69z8hbbba1w59nbcylfglsh4lvb9fnc5-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7...
/nix/store/hgrbkd9n70xmxgyn19hqr5b3qj1r863v-ocaml4.06.1-reason-3.3.7
```
