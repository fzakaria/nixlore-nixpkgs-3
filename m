From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.1 -> 1.7.2
Date: Wed, 13 Jun 2018 16:56:18 +0000
Message-ID: <41933.c397010290@nixpkgs.nixlore.dev>
In-Reply-To: <41933@nixpkgs.nixlore.dev>
References: <41933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41933#issuecomment-397010290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41933&attempt_id=6bdb6839-1532-4bae-9868-b28d51113df9)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frs375z9fgwswg7fh2lhzz7jnzfjwji0-unbound-1.7.2-lib/lib
patching script interpreter paths in /nix/store/frs375z9fgwswg7fh2lhzz7jnzfjwji0-unbound-1.7.2-lib
checking for references to /build in /nix/store/frs375z9fgwswg7fh2lhzz7jnzfjwji0-unbound-1.7.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/l5mlxkfblj349jdjsidznhlaw24i4hly-unbound-1.7.2-man
gzipping man pages under /nix/store/l5mlxkfblj349jdjsidznhlaw24i4hly-unbound-1.7.2-man/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l5mlxkfblj349jdjsidznhlaw24i4hly-unbound-1.7.2-man
checking for references to /build in /nix/store/l5mlxkfblj349jdjsidznhlaw24i4hly-unbound-1.7.2-man...
/nix/store/pka3ii26dp5xsxi7xs2rx3laxca2bv9l-unbound-1.7.2
```
