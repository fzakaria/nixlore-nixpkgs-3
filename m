From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sat, 10 Mar 2018 09:59:41 +0000
Message-ID: <36428.c372018153@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#issuecomment-372018153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36428&attempt_id=c64f3346-39d6-46fd-94a3-71a4aad3c089)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0
shrinking /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0/lib/ocaml/4.06.1/site-lib/core_kernel/core_kernel.cmxs
shrinking /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0/lib/ocaml/4.06.1/site-lib/core_kernel/base_for_tests/base_for_tests.cmxs
shrinking /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0/lib/ocaml/4.06.1/site-lib/stubslibs/dllcore_kernel_stubs.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0/lib 
patching script interpreter paths in /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0
checking for references to /tmp/nix-build-ocaml4.06.1-core_kernel-0.10.0.drv-0 in /nix/store/156xdjzrfhkwac2ibmac5zn64cr2b0zj-ocaml4.06.1-core_kernel-0.10.0...
cannot build derivation ‘/nix/store/2sc1jqmd3mmj5dckscvjca3g86jmpap8-satysfi-2018-03-07.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2sc1jqmd3mmj5dckscvjca3g86jmpap8-satysfi-2018-03-07.drv’ failed
```
