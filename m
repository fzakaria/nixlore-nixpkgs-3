From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reason: 3.3.3 -> 3.3.7
Date: Sun, 28 Oct 2018 13:03:39 +0000
Message-ID: <49325.c433703552@nixpkgs.nixlore.dev>
In-Reply-To: <49325@nixpkgs.nixlore.dev>
References: <49325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49325#issuecomment-433703552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49325&attempt_id=2fda68ee-17f3-47a5-bedc-702391c83c1c)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/bin/refmt
shrinking /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/reason.cmxs
shrinking /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/easy_format/reason.easy_format.cmxs
shrinking /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/rtop/rtop.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/lib  /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/bin
patching script interpreter paths in /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7
/nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/hwf2kgm1ad03dibzxc7ym5dvfjysvp7h-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7...
/nix/store/mm3a5y3bdpa3kpmk8h4xzbgg9cmgccjd-ocaml4.06.1-reason-3.3.7
```
