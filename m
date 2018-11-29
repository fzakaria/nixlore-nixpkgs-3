From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 2.0.0 -> 2.1.1
Date: Thu, 29 Nov 2018 20:55:34 +0000
Message-ID: <51247.c442989829@nixpkgs.nixlore.dev>
In-Reply-To: <51247@nixpkgs.nixlore.dev>
References: <51247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51247#issuecomment-442989829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51247&attempt_id=8cf89a59-9cd9-40d0-8f29-5623fca5c4ae)

Attempted: cockroachdb

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/8ica1wsag47g9qk0zh3vn9zdj6py6spm-cockroach-2.1.1-bin/bin
patching script interpreter paths in /nix/store/8ica1wsag47g9qk0zh3vn9zdj6py6spm-cockroach-2.1.1-bin
checking for references to /build in /nix/store/8ica1wsag47g9qk0zh3vn9zdj6py6spm-cockroach-2.1.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/lvmz0xjizpj6niknwfxzajwa7w9j068n-cockroach-2.1.1-man
gzipping man pages under /nix/store/lvmz0xjizpj6niknwfxzajwa7w9j068n-cockroach-2.1.1-man/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lvmz0xjizpj6niknwfxzajwa7w9j068n-cockroach-2.1.1-man
checking for references to /build in /nix/store/lvmz0xjizpj6niknwfxzajwa7w9j068n-cockroach-2.1.1-man...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/8ica1wsag47g9qk0zh3vn9zdj6py6spm-cockroach-2.1.1-bin
```
