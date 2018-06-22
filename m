From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.0.5 -> 3.1.0
Date: Fri, 22 Jun 2018 20:18:27 +0000
Message-ID: <42386.c399570062@nixpkgs.nixlore.dev>
In-Reply-To: <42386@nixpkgs.nixlore.dev>
References: <42386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42386#issuecomment-399570062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42386&attempt_id=a1d4d49a-be93-4b0f-b4cf-c8e7b63b41e4)

Attempted: ocamlPackages.merlin

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0
shrinking /nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0/bin/ocamlmerlin
shrinking /nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0/bin/ocamlmerlin-server
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0/bin
patching script interpreter paths in /nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0
checking for references to /build in /nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0...
/nix/store/pv8zipg8d9098pb2bzhqwb781v62lqs1-merlin-3.1.0
```
