From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reason: 3.3.3 -> 3.3.7
Date: Sun, 28 Oct 2018 10:02:31 +0000
Message-ID: <49325.c433691390@nixpkgs.nixlore.dev>
In-Reply-To: <49325@nixpkgs.nixlore.dev>
References: <49325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49325#issuecomment-433691390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49325&attempt_id=5d3a01d3-4f74-49ff-8903-5bb6fa31c9f0)

Attempted: reason

Partial log (click to expand)
```
installing
Processing file reason.install as reason.
Processing file rtop.install as rtop.
post-installation fixup
moving /nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7/doc to /nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7/share/doc
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7/lib  /nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7/bin
patching script interpreter paths in /nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7
/nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/bnnim7p5y62yfmbqna7hh0x3prl38x51-ocaml-4.06.1/bin/ocaml"
/nix/store/gw7rvx6y9xbvxviqgqgy2jh9agl742q3-ocaml4.06.1-reason-3.3.7
```
