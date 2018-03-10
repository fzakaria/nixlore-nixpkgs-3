From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sat, 10 Mar 2018 10:06:07 +0000
Message-ID: <36428.c372018488@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#issuecomment-372018488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36428&attempt_id=93d78408-8b00-4907-938c-d482fdd0b16f)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0
shrinking /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0/lib/ocaml/4.06.1/site-lib/stubslibs/dllcore_kernel_stubs.so
shrinking /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0/lib/ocaml/4.06.1/site-lib/core_kernel/core_kernel.cmxs
shrinking /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0/lib/ocaml/4.06.1/site-lib/core_kernel/base_for_tests/base_for_tests.cmxs
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0/lib
patching script interpreter paths in /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0
checking for references to /build in /nix/store/m9s5m9mvn035gbc7d9ajif2ck73cwnr4-ocaml4.06.1-core_kernel-0.10.0...
cannot build derivation '/nix/store/akzna1y18hmf0xvf3mf9j0q7r7200w7c-satysfi-2018-03-07.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/akzna1y18hmf0xvf3mf9j0q7r7200w7c-satysfi-2018-03-07.drv' failed
```
