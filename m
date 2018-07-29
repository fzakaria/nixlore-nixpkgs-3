From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.jingoo: 1.2.7 -> 1.2.18
Date: Sun, 29 Jul 2018 19:17:30 +0000
Message-ID: <44106.c408699256@nixpkgs.nixlore.dev>
In-Reply-To: <44106@nixpkgs.nixlore.dev>
References: <44106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44106#issuecomment-408699256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44106&attempt_id=a9392973-e35a-4ac6-b880-6f3cc0401356)

Attempted: ocamlPackages.jingoo

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y8l7kp5j5xyg0y8i9r054nn3dwcnlm3f-ocaml4.06.1-jingoo-1.2.18
shrinking /nix/store/y8l7kp5j5xyg0y8i9r054nn3dwcnlm3f-ocaml4.06.1-jingoo-1.2.18/lib/ocaml/4.06.1/site-lib/jingoo/jingoo_mt.o
wrong ELF type
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8l7kp5j5xyg0y8i9r054nn3dwcnlm3f-ocaml4.06.1-jingoo-1.2.18/lib
patching script interpreter paths in /nix/store/y8l7kp5j5xyg0y8i9r054nn3dwcnlm3f-ocaml4.06.1-jingoo-1.2.18
checking for references to /build in /nix/store/y8l7kp5j5xyg0y8i9r054nn3dwcnlm3f-ocaml4.06.1-jingoo-1.2.18...
wrong ELF type
/nix/store/y8l7kp5j5xyg0y8i9r054nn3dwcnlm3f-ocaml4.06.1-jingoo-1.2.18
```
