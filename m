From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: 4.07.0+beta2 -> 4.07.0+rc1
Date: Wed, 20 Jun 2018 05:46:41 +0000
Message-ID: <42257.c398631262@nixpkgs.nixlore.dev>
In-Reply-To: <42257@nixpkgs.nixlore.dev>
References: <42257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42257#issuecomment-398631262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42257&attempt_id=31e05af8-7e6a-441a-9e78-7e02e1bd3c2a)

Attempted: ocaml-ng.ocamlPackages_4_07.ocaml

Partial log (click to expand)
```
gzipping man pages under /nix/store/7fiiyfx5lcz2fmald3hk5s1wclxx90r0-ocaml-4.07.0+rc1/share/man/
patching script interpreter paths in /nix/store/7fiiyfx5lcz2fmald3hk5s1wclxx90r0-ocaml-4.07.0+rc1
/nix/store/7fiiyfx5lcz2fmald3hk5s1wclxx90r0-ocaml-4.07.0+rc1/bin/ocaml-instr-graph: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/7fiiyfx5lcz2fmald3hk5s1wclxx90r0-ocaml-4.07.0+rc1/bin/ocaml-instr-report: interpreter directive changed from "/bin/awk -f" to "/nix/store/78pbbplc43fd9nax9b02xxfhb9rzmfy9-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/7fiiyfx5lcz2fmald3hk5s1wclxx90r0-ocaml-4.07.0+rc1...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
```
