From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Fri, 24 Aug 2018 11:20:25 +0000
Message-ID: <45566.c415730309@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-415730309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45566&attempt_id=693892f2-6d16-4d89-a74e-a6f148cf5443)

Attempted: reason

Partial log (click to expand)
```
Warning 3: deprecated: String.lowercase
Use String.lowercase_ascii instead.
    ocamlopt src/reason-parser/.reason.objs/reason_oprint.{cmx,o}
File "src/reason-parser/reason_oprint.ml", line 201, characters 27-42:
Warning 52: Code should not depend on the actual values of
this constructor's arguments. They are only for information
and may change in future versions. (See manual section 8.5)
make: *** [Makefile:8: build] Error 1
builder for '/nix/store/sfnysr64wfgz1bildgmvh4sjizhzwnq1-ocaml-reason-3.3.3.drv' failed with exit code 2
error: build of '/nix/store/sfnysr64wfgz1bildgmvh4sjizhzwnq1-ocaml-reason-3.3.3.drv' failed
```
