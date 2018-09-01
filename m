From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason: remove spurious dependency on opam
Date: Sat, 01 Sep 2018 04:56:12 +0000
Message-ID: <45892.c417833155@nixpkgs.nixlore.dev>
In-Reply-To: <45892@nixpkgs.nixlore.dev>
References: <45892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45892#issuecomment-417833155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45892&attempt_id=8e5f91a9-c8a2-49c4-a676-8b9d5584e6c1)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/lib/ocaml/4.06.1/site-lib/rtop/rtop.cmxs
shrinking /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/lib/ocaml/4.06.1/site-lib/reason/reason.cmxs
shrinking /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/lib/ocaml/4.06.1/site-lib/reason/easy_format/reason.easy_format.cmxs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/lib  /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/bin
patching script interpreter paths in /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3
/nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/qzsja41zxyp12x4w03djq3k3rhq8qzww-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3...
/nix/store/g34g0k294z7g7l417n637vmi930l2dds-ocaml4.06.1-reason-3.3.3
```
