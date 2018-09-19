From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Wed, 19 Sep 2018 17:46:00 +0000
Message-ID: <46906.c422895854@nixpkgs.nixlore.dev>
In-Reply-To: <46906@nixpkgs.nixlore.dev>
References: <46906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46906#issuecomment-422895854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46906&attempt_id=d11d3096-9fbb-4674-a24a-67a9c93148ff)

Attempted: ocamlPackages.git-unix

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5/doc to /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5
shrinking /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5/lib/ocaml/4.06.1/site-lib/git-unix/git_unix.cmxs
shrinking /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5/bin/ogit
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5/lib  /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5/bin
patching script interpreter paths in /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5
checking for references to /build in /nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5...
/nix/store/a8gvy4cszc0gy7fn5zw6wqrv0kxh39bp-ocaml4.06.1-git-unix-1.11.5
```
