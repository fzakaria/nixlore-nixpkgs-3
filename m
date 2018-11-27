From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: disable parallel building on Darwin
Date: Tue, 27 Nov 2018 20:59:42 +0000
Message-ID: <51142.c442214920@nixpkgs.nixlore.dev>
In-Reply-To: <51142@nixpkgs.nixlore.dev>
References: <51142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51142#issuecomment-442214920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51142&attempt_id=646474db-d29d-4eac-b3c4-9a3f38f8b4ba)

Attempted: postgresql

Partial log (click to expand)
```
checking for references to /build in /nix/store/ns72q9ms8xl5ziqn26v3yafv9y7pyv0l-postgresql-9.6.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/8xrs0ip6p0xasqaqszhkr2nw18iw8ixf-postgresql-9.6.10-doc
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8xrs0ip6p0xasqaqszhkr2nw18iw8ixf-postgresql-9.6.10-doc
checking for references to /build in /nix/store/8xrs0ip6p0xasqaqszhkr2nw18iw8ixf-postgresql-9.6.10-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/prnx1lc8cbksff31c4i4ygzkkqx2qppx-postgresql-9.6.10-man
gzipping man pages under /nix/store/prnx1lc8cbksff31c4i4ygzkkqx2qppx-postgresql-9.6.10-man/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/prnx1lc8cbksff31c4i4ygzkkqx2qppx-postgresql-9.6.10-man
checking for references to /build in /nix/store/prnx1lc8cbksff31c4i4ygzkkqx2qppx-postgresql-9.6.10-man...
```
