From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.4.0 -> 1.5.0
Date: Wed, 07 Nov 2018 16:06:17 +0000
Message-ID: <49848.c436676778@nixpkgs.nixlore.dev>
In-Reply-To: <49848@nixpkgs.nixlore.dev>
References: <49848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49848#issuecomment-436676778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49848&attempt_id=60776657-807d-44df-98c6-006e1af60e7b)

Attempted: reason

Partial log (click to expand)
```
        bash src/reason-parser/reason_parser.messages
Read 2397 sample input sentences and 2397 error messages.
      menhir src/reason-parser/reason_parser_message.ml
Read 2397 sample input sentences and 2397 error messages.
installing
Processing file rtop.install as rtop.
Processing file reason.install as reason.
/nix/store/9pifap75pkb9ifmdqh0irn8wgc3q38s6-stdenv-linux/setup: line 1302: reason.install: command not found
builder for '/nix/store/03dh455dq13bzcshm7c15y41klv8v5ym-ocaml4.06.1-reason-3.3.7.drv' failed with exit code 127
error: build of '/nix/store/03dh455dq13bzcshm7c15y41klv8v5ym-ocaml4.06.1-reason-3.3.7.drv' failed
```
