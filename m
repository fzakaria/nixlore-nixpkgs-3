From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.3 -> 1.8.0
Date: Thu, 20 Sep 2018 06:57:56 +0000
Message-ID: <46938.c423063089@nixpkgs.nixlore.dev>
In-Reply-To: <46938@nixpkgs.nixlore.dev>
References: <46938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46938#issuecomment-423063089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46938&attempt_id=e5bcd617-5296-4382-80a8-597d946a4203)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3wqyy015fvahi975jnxsd9xhcfx1cff-unbound-1.8.0-lib/lib
patching script interpreter paths in /nix/store/z3wqyy015fvahi975jnxsd9xhcfx1cff-unbound-1.8.0-lib
checking for references to /build in /nix/store/z3wqyy015fvahi975jnxsd9xhcfx1cff-unbound-1.8.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/0niabvh2i30717fgcd4c690di03kjhk8-unbound-1.8.0-man
gzipping man pages under /nix/store/0niabvh2i30717fgcd4c690di03kjhk8-unbound-1.8.0-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0niabvh2i30717fgcd4c690di03kjhk8-unbound-1.8.0-man
checking for references to /build in /nix/store/0niabvh2i30717fgcd4c690di03kjhk8-unbound-1.8.0-man...
/nix/store/wgxdq0vjvcjxxjc4329rvhh2znjswgb5-unbound-1.8.0
```
