From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.core_kernel: 0.11.0 -> 0.11.1
Date: Wed, 01 Aug 2018 09:54:51 +0000
Message-ID: <44289.c409520368@nixpkgs.nixlore.dev>
In-Reply-To: <44289@nixpkgs.nixlore.dev>
References: <44289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44289#issuecomment-409520368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44289&attempt_id=faa92682-9958-47ec-b2e8-22fc3806c3df)

Attempted: ocamlPackages.core_kernel

Partial log (click to expand)
```
moving /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1/doc to /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1
shrinking /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1/lib/ocaml/4.06.1/site-lib/stublibs/dllcore_kernel_stubs.so
shrinking /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1/lib/ocaml/4.06.1/site-lib/core_kernel/base_for_tests/base_for_tests.cmxs
shrinking /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1/lib/ocaml/4.06.1/site-lib/core_kernel/core_kernel.cmxs
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1/lib
patching script interpreter paths in /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1
checking for references to /build in /nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1...
/nix/store/a02ixkl36g3gs11qg7h4zndcpk9p63wg-ocaml4.06.1-core_kernel-0.11.1
```
