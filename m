From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reason: 3.3.3 -> 3.3.7
Date: Sun, 28 Oct 2018 13:05:13 +0000
Message-ID: <49325.c433703661@nixpkgs.nixlore.dev>
In-Reply-To: <49325@nixpkgs.nixlore.dev>
References: <49325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49325#issuecomment-433703661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49325&attempt_id=c17450fe-e133-4bca-bcea-82a6e0c5df01)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/bin/ocamlmerlin-reason
shrinking /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/rtop/rtop.cmxs
shrinking /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/reason.cmxs
shrinking /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/easy_format/reason.easy_format.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/lib  /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/bin
patching script interpreter paths in /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7
/nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/69z8hbbba1w59nbcylfglsh4lvb9fnc5-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7...
/nix/store/8lr2arg8sr4s8f96nabcndi1cs0bx4kn-ocaml4.06.1-reason-3.3.7
```
