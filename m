From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: init at 4.07.0+beta2
Date: Wed, 18 Apr 2018 18:36:41 +0000
Message-ID: <39114.c382486894@nixpkgs.nixlore.dev>
In-Reply-To: <39114@nixpkgs.nixlore.dev>
References: <39114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39114#issuecomment-382486894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39114&attempt_id=cfff15b8-9262-49c8-b516-8e00262ba555)

Attempted: ocaml-ng.ocamlPackages_4_07.ocaml

Partial log (click to expand)
```
gzipping man pages under /nix/store/ny3fa0zgdflyd9fl3q8bpdpk1yr8q01w-ocaml-4.07.0+beta2/share/man/
patching script interpreter paths in /nix/store/ny3fa0zgdflyd9fl3q8bpdpk1yr8q01w-ocaml-4.07.0+beta2
/nix/store/ny3fa0zgdflyd9fl3q8bpdpk1yr8q01w-ocaml-4.07.0+beta2/bin/ocaml-instr-report: interpreter directive changed from "/bin/awk -f" to "/nix/store/422ndaznfm013f2mgmb6b35zpxsx0b9l-gawk-4.2.1/bin/awk -f"
/nix/store/ny3fa0zgdflyd9fl3q8bpdpk1yr8q01w-ocaml-4.07.0+beta2/bin/ocaml-instr-graph: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ny3fa0zgdflyd9fl3q8bpdpk1yr8q01w-ocaml-4.07.0+beta2...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/ny3fa0zgdflyd9fl3q8bpdpk1yr8q01w-ocaml-4.07.0+beta2
```
