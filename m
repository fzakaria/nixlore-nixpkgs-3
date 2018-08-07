From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: 3.0.4 -> 3.3.2
Date: Tue, 07 Aug 2018 07:01:23 +0000
Message-ID: <44593.c410954873@nixpkgs.nixlore.dev>
In-Reply-To: <44593@nixpkgs.nixlore.dev>
References: <44593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44593#issuecomment-410954873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44593&attempt_id=c633fadf-2d19-451b-ba00-a8ba29be4830)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/refmt
shrinking /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/refmttype
shrinking /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/reactjs_jsx_ppx_v2
shrinking /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/testOprint
shrinking /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/ocamlmerlin-reason
patching script interpreter paths in /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2
/nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/iw53m92hfyxm9wxw5vf7kghv2j8sg67b-ocaml-4.05.0/bin/ocaml"
/nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2...
/nix/store/l8h2c680hz64n3q60pqd4c38n842a4f0-ocaml-reason-3.3.2
```
