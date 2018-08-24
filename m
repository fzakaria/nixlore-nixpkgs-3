From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Fri, 24 Aug 2018 11:26:03 +0000
Message-ID: <45566.c415731422@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-415731422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45566&attempt_id=79f04bf6-699e-43c4-a580-a2efd2083038)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/bin/refmt
shrinking /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/bin/testOprint
shrinking /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/lib/ocaml/4.05.0/site-lib/reason/reason.cmxs
shrinking /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/lib/ocaml/4.05.0/site-lib/reason/easy_format/reason.easy_format.cmxs
shrinking /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/lib/ocaml/4.05.0/site-lib/rtop/rtop.cmxs
patching script interpreter paths in /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3
/nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/hc888iabya82y3axi99sr0a3bjnm8z7h-ocaml-4.05.0/bin/ocaml"
checking for references to /build in /nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3...
/nix/store/m4q5cr4wx7yy0qls7ag1pq7m7idxxmg0-ocaml-reason-3.3.3
```
