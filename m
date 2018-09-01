From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason: remove spurious dependency on opam
Date: Sat, 01 Sep 2018 10:30:54 +0000
Message-ID: <45892.c417849209@nixpkgs.nixlore.dev>
In-Reply-To: <45892@nixpkgs.nixlore.dev>
References: <45892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45892#issuecomment-417849209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45892&attempt_id=1dc8a31c-df27-4a9f-8e14-c9a00b5196f8)

Attempted: ocamlPackages.reason

Partial log (click to expand)
```
shrinking /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/bin/refmt
shrinking /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/bin/refmttype
shrinking /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/bin/ocamlmerlin-reason
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/lib  /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/bin
patching script interpreter paths in /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3
/nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/plhkx3w0n3ad6kn40936ic73k6wx28fm-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3...
/nix/store/v3n3rzb73krg1a8gbjrx6wnlg8lc3hx5-ocaml4.06.1-reason-3.3.3
```
