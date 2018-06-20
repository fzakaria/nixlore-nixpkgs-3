From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: 4.07.0+beta2 -> 4.07.0+rc1
Date: Wed, 20 Jun 2018 06:05:11 +0000
Message-ID: <42257.c398634434@nixpkgs.nixlore.dev>
In-Reply-To: <42257@nixpkgs.nixlore.dev>
References: <42257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42257#issuecomment-398634434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42257&attempt_id=f20e14a4-7431-461e-818c-fdb11fe7356c)

Attempted: ocaml-ng.ocamlPackages_4_07.ocaml

Partial log (click to expand)
```
gzipping man pages under /nix/store/cf85kplbi8rz0j73ippgwpfqlca0bv57-ocaml-4.07.0+rc1/share/man/
patching script interpreter paths in /nix/store/cf85kplbi8rz0j73ippgwpfqlca0bv57-ocaml-4.07.0+rc1
/nix/store/cf85kplbi8rz0j73ippgwpfqlca0bv57-ocaml-4.07.0+rc1/bin/ocaml-instr-report: interpreter directive changed from "/bin/awk -f" to "/nix/store/6ib3934nzi4vy8c8gvm3c2ai02f2fljh-gawk-4.2.1/bin/awk -f"
/nix/store/cf85kplbi8rz0j73ippgwpfqlca0bv57-ocaml-4.07.0+rc1/bin/ocaml-instr-graph: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/cf85kplbi8rz0j73ippgwpfqlca0bv57-ocaml-4.07.0+rc1...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/cf85kplbi8rz0j73ippgwpfqlca0bv57-ocaml-4.07.0+rc1
```
