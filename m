From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: init at 4.07.0+beta2
Date: Wed, 18 Apr 2018 18:28:56 +0000
Message-ID: <39114.c382484540@nixpkgs.nixlore.dev>
In-Reply-To: <39114@nixpkgs.nixlore.dev>
References: <39114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39114#issuecomment-382484540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39114&attempt_id=e7621ef0-58fb-4136-b40d-1506a1b13303)

Attempted: ocaml-ng.ocamlPackages_4_07.ocaml

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/d3zmchs0vryn9c7icxr1jgwq0skmq9yd-ocaml-4.07.0+beta2
/nix/store/d3zmchs0vryn9c7icxr1jgwq0skmq9yd-ocaml-4.07.0+beta2/bin/ocaml-instr-report: interpreter directive changed from "/bin/awk -f" to "/nix/store/zvbb1hk83r1m64k7p4a8wb4wvfw11776-gawk-4.2.1/bin/awk -f"
/nix/store/d3zmchs0vryn9c7icxr1jgwq0skmq9yd-ocaml-4.07.0+beta2/bin/ocaml-instr-graph: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/d3zmchs0vryn9c7icxr1jgwq0skmq9yd-ocaml-4.07.0+beta2...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/d3zmchs0vryn9c7icxr1jgwq0skmq9yd-ocaml-4.07.0+beta2
```
