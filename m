From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reason: 3.3.3 -> 3.3.7
Date: Sun, 28 Oct 2018 13:04:05 +0000
Message-ID: <49325.c433703580@nixpkgs.nixlore.dev>
In-Reply-To: <49325@nixpkgs.nixlore.dev>
References: <49325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49325#issuecomment-433703580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49325&attempt_id=5ab7d285-1da6-45f3-97b2-e575ced01365)

Attempted: reason

Partial log (click to expand)
```
installing
Processing file reason.install as reason.
Processing file rtop.install as rtop.
post-installation fixup
moving /nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7/doc to /nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7/lib  /nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7/bin
patching script interpreter paths in /nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7
/nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/bnnim7p5y62yfmbqna7hh0x3prl38x51-ocaml-4.06.1/bin/ocaml"
/nix/store/i8p47jwflgj1xzfid19yaalfkrqx4il3-ocaml4.06.1-reason-3.3.7
```
