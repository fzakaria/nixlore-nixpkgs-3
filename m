From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sawja: 1.5.2 -> 1.5.3
Date: Thu, 08 Mar 2018 20:47:43 +0000
Message-ID: <36562.c371619135@nixpkgs.nixlore.dev>
In-Reply-To: <36562@nixpkgs.nixlore.dev>
References: <36562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36562#issuecomment-371619135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36562&attempt_id=773ee89e-3d0d-4ed4-8e51-46370465e6f1)

Partial log (click to expand)
```
shrinking /nix/store/5186s11wlr6da7c7hz5mysz43ikk82q1-ocaml4.06.1-sawja-1.5.3/lib/ocaml/4.06.1/site-lib/sawja/sawja_pack.o
wrong ELF type
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5186s11wlr6da7c7hz5mysz43ikk82q1-ocaml4.06.1-sawja-1.5.3/lib 
patching script interpreter paths in /nix/store/5186s11wlr6da7c7hz5mysz43ikk82q1-ocaml4.06.1-sawja-1.5.3
checking for references to /tmp/nix-build-ocaml4.06.1-sawja-1.5.3.drv-0 in /nix/store/5186s11wlr6da7c7hz5mysz43ikk82q1-ocaml4.06.1-sawja-1.5.3...
wrong ELF type
/nix/store/yfjjl3qdrg8bvkk87c8w1p18bbbc743a-ocaml4.04.2-sawja-1.5.3
/nix/store/bxyym3fcy80hj8658csnp8xass1yqfxf-ocaml4.05.0-sawja-1.5.3
/nix/store/5186s11wlr6da7c7hz5mysz43ikk82q1-ocaml4.06.1-sawja-1.5.3
```
