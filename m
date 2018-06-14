From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gloox: 1.0.20 -> 1.0.21
Date: Thu, 14 Jun 2018 15:29:14 +0000
Message-ID: <42017.c397337135@nixpkgs.nixlore.dev>
In-Reply-To: <42017@nixpkgs.nixlore.dev>
References: <42017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42017#issuecomment-397337135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42017&attempt_id=5bc6cf3c-437e-49a7-9358-07e955e4e538)

Attempted: gloox

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c gloox-config '/nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21/bin'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21/lib/pkgconfig'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 gloox.pc '/nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-gloox-1.0.21.drv-0/gloox-1.0.21'
make[1]: Leaving directory '/private/tmp/nix-build-gloox-1.0.21.drv-0/gloox-1.0.21'
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21/lib  /nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21/bin
patching script interpreter paths in /nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21
/nix/store/3hhbadxj9465isxr297k4aifwyvxq4h2-gloox-1.0.21/bin/gloox-config: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
```
