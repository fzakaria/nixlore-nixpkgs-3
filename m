From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-4.07: 4.07.0+rc1 -> 4.07.0
Date: Mon, 16 Jul 2018 19:28:20 +0000
Message-ID: <43635.c405354383@nixpkgs.nixlore.dev>
In-Reply-To: <43635@nixpkgs.nixlore.dev>
References: <43635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43635#issuecomment-405354383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43635&attempt_id=f07327f0-f64b-4d3e-b4c5-79ef5bf28074)

Attempted: ocaml-ng.ocamlPackages_latest.ocaml

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/n3yv27vrp6g5l1lm4jxb3172j932lk9s-ocaml-4.07.0
/nix/store/n3yv27vrp6g5l1lm4jxb3172j932lk9s-ocaml-4.07.0/bin/ocaml-instr-graph: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/n3yv27vrp6g5l1lm4jxb3172j932lk9s-ocaml-4.07.0/bin/ocaml-instr-report: interpreter directive changed from "/bin/awk -f" to "/nix/store/b9hrn6k6x21iirvvzdwdwvynxgxn94l7-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/n3yv27vrp6g5l1lm4jxb3172j932lk9s-ocaml-4.07.0...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/n3yv27vrp6g5l1lm4jxb3172j932lk9s-ocaml-4.07.0
```
