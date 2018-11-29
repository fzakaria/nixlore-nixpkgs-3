From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.visitors: 20171124 -> 20180513
Date: Thu, 29 Nov 2018 13:39:16 +0000
Message-ID: <50671.c442836641@nixpkgs.nixlore.dev>
In-Reply-To: <50671@nixpkgs.nixlore.dev>
References: <50671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50671#issuecomment-442836641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50671&attempt_id=8cb534a8-76c6-4fd3-b6ca-083a55fafbc9)

Attempted: ocamlPackages.visitors

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513
shrinking /nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513/lib/ocaml/4.06.1/site-lib/visitors/VisitorsRuntime.o
wrong ELF type
shrinking /nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513/lib/ocaml/4.06.1/site-lib/visitors/ppx_deriving_visitors.cmxs
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513/lib
patching script interpreter paths in /nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513
checking for references to /build in /nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513...
wrong ELF type
/nix/store/fj878mmqkk5gwvvhrlqyd0cskqvpzcmg-ocaml4.06.1-visitors-20180513
```
