From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.4.0 -> 1.5.0
Date: Wed, 07 Nov 2018 16:06:06 +0000
Message-ID: <49848.c436676712@nixpkgs.nixlore.dev>
In-Reply-To: <49848@nixpkgs.nixlore.dev>
References: <49848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49848#issuecomment-436676712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49848&attempt_id=993097bd-1454-47f4-b2ed-84a7d8f51f87)

Attempted: reason

Partial log (click to expand)
```
        bash src/reason-parser/reason_parser.messages
Read 2397 sample input sentences and 2397 error messages.
      menhir src/reason-parser/reason_parser_message.ml
Read 2397 sample input sentences and 2397 error messages.
installing
Processing file reason.install as reason.
Processing file rtop.install as rtop.
/nix/store/d9xpfvcvhjkvjcy42667hn4cvwnc2p8q-stdenv-linux/setup: line 1302: reason.install: command not found
builder for '/nix/store/d4g039kmmwg6fw5rfkn55b37zsfbdzl0-ocaml4.06.1-reason-3.3.7.drv' failed with exit code 127
error: build of '/nix/store/d4g039kmmwg6fw5rfkn55b37zsfbdzl0-ocaml4.06.1-reason-3.3.7.drv' failed
```
