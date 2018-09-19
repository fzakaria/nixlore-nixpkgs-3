From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] link-grammar: init at 5.5.0
Date: Wed, 19 Sep 2018 13:31:19 +0000
Message-ID: <46863.c422804406@nixpkgs.nixlore.dev>
In-Reply-To: <46863@nixpkgs.nixlore.dev>
References: <46863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46863#issuecomment-422804406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46863&attempt_id=4b491a62-711b-4e46-8842-71e0f78cc988)

Attempted: link-grammar

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkr8vn7x0z1qp4az9ny4nq5cq1cpg0lw-link-grammar-5.5.1-dev/lib
patching script interpreter paths in /nix/store/mkr8vn7x0z1qp4az9ny4nq5cq1cpg0lw-link-grammar-5.5.1-dev
checking for references to /build in /nix/store/mkr8vn7x0z1qp4az9ny4nq5cq1cpg0lw-link-grammar-5.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/62kvmv4041rf9x4d4ddb8k1nihlam68w-link-grammar-5.5.1-man
gzipping man pages under /nix/store/62kvmv4041rf9x4d4ddb8k1nihlam68w-link-grammar-5.5.1-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/62kvmv4041rf9x4d4ddb8k1nihlam68w-link-grammar-5.5.1-man
checking for references to /build in /nix/store/62kvmv4041rf9x4d4ddb8k1nihlam68w-link-grammar-5.5.1-man...
/nix/store/w693dbqmhmlmw6vz4bp6xl8djfhfy72g-link-grammar-5.5.1-bin
```
