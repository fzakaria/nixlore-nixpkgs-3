From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.visitors: 20171124 -> 20180513
Date: Thu, 29 Nov 2018 13:38:21 +0000
Message-ID: <50671.c442836374@nixpkgs.nixlore.dev>
In-Reply-To: <50671@nixpkgs.nixlore.dev>
References: <50671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50671#issuecomment-442836374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50671&attempt_id=7f2f2d7b-338e-4378-a434-ce61168001d3)

Attempted: ocamlPackages.visitors

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513
shrinking /nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513/lib/ocaml/4.06.1/site-lib/visitors/ppx_deriving_visitors.cmxs
shrinking /nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513/lib/ocaml/4.06.1/site-lib/visitors/VisitorsRuntime.o
wrong ELF type
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513/lib
patching script interpreter paths in /nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513
checking for references to /build in /nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513...
wrong ELF type
/nix/store/2m9d6p7jbkx8qj9y09xr6x3dr4yaip0m-ocaml4.06.1-visitors-20180513
```
