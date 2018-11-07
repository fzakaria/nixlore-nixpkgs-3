From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.4.0 -> 1.5.0
Date: Wed, 07 Nov 2018 16:06:39 +0000
Message-ID: <49848.c436676906@nixpkgs.nixlore.dev>
In-Reply-To: <49848@nixpkgs.nixlore.dev>
References: <49848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49848#issuecomment-436676906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49848&attempt_id=89ada8b2-ad88-463a-b5c0-91af28b9820a)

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
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: line 1308: reason.install: command not found
builder for '/nix/store/2w1n9dqgqpmy3vhp5a9xjng682cga19q-ocaml4.06.1-reason-3.3.7.drv' failed with exit code 127
error: build of '/nix/store/2w1n9dqgqpmy3vhp5a9xjng682cga19q-ocaml4.06.1-reason-3.3.7.drv' failed
```
