From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iasl: 20180313 -> 20180508, temporary fix for upstream issue #387
Date: Wed, 16 May 2018 19:50:57 +0000
Message-ID: <40608.c389644166@nixpkgs.nixlore.dev>
In-Reply-To: <40608@nixpkgs.nixlore.dev>
References: <40608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40608#issuecomment-389644166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40608&attempt_id=25775d14-395c-42d0-9c78-cc3250b68dcc)

Attempted: iasl

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8z3bhsbbyv11v1q6j1kv9zb65ga6qnwg-iasl-20180508
shrinking /nix/store/8z3bhsbbyv11v1q6j1kv9zb65ga6qnwg-iasl-20180508/bin/iasl
strip is /nix/store/ks7k1wdljx2knaayzr528cwbj6v970km-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8z3bhsbbyv11v1q6j1kv9zb65ga6qnwg-iasl-20180508/bin
patching script interpreter paths in /nix/store/8z3bhsbbyv11v1q6j1kv9zb65ga6qnwg-iasl-20180508
checking for references to /build in /nix/store/8z3bhsbbyv11v1q6j1kv9zb65ga6qnwg-iasl-20180508...
/nix/store/8z3bhsbbyv11v1q6j1kv9zb65ga6qnwg-iasl-20180508
```
