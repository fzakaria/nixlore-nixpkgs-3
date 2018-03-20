From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.1.0 -> 6.1.1
Date: Tue, 20 Mar 2018 19:33:28 +0000
Message-ID: <37481.c374728356@nixpkgs.nixlore.dev>
In-Reply-To: <37481@nixpkgs.nixlore.dev>
References: <37481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37481#issuecomment-374728356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37481&attempt_id=2adbb90b-9c53-4f2d-b739-4c51c122b20a)

Attempted: libpqxx

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1
shrinking /nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1/lib/libpqxx-6.1.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1/lib  /nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1/bin
patching script interpreter paths in /nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1
/nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1...
/nix/store/ahqx47ggkaj2rdb4rdsh2nc4m6l1wwx5-libpqxx-6.1.1
```
