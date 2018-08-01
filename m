From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.core_kernel: 0.11.0 -> 0.11.1
Date: Wed, 01 Aug 2018 09:54:37 +0000
Message-ID: <44289.c409520297@nixpkgs.nixlore.dev>
In-Reply-To: <44289@nixpkgs.nixlore.dev>
References: <44289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44289#issuecomment-409520297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44289&attempt_id=4a567d87-f5ad-4468-9585-6781633f6f1d)

Attempted: ocamlPackages.core_kernel

Partial log (click to expand)
```
moving /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1/doc to /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1
shrinking /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1/lib/ocaml/4.05.0/site-lib/stublibs/dllcore_kernel_stubs.so
shrinking /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1/lib/ocaml/4.05.0/site-lib/core_kernel/core_kernel.cmxs
shrinking /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1/lib/ocaml/4.05.0/site-lib/core_kernel/base_for_tests/base_for_tests.cmxs
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1/lib
patching script interpreter paths in /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1
checking for references to /build in /nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1...
/nix/store/lfnf5fsgyhz9j3l8x8500az3jhqwaa9a-ocaml4.05.0-core_kernel-0.11.1
```
