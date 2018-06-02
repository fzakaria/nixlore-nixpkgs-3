From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: add nss to allow for building pdfsig
Date: Sat, 02 Jun 2018 11:57:40 +0000
Message-ID: <30037.c394081982@nixpkgs.nixlore.dev>
In-Reply-To: <30037@nixpkgs.nixlore.dev>
References: <30037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30037#issuecomment-394081982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30037&attempt_id=d71fbb0a-bde6-450e-98c5-43bb29c11713)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/5nbpjp9rr2kr9ic0lc0yj7nzwncwgwwc-poppler-utils-0.65.0/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nbpjp9rr2kr9ic0lc0yj7nzwncwgwwc-poppler-utils-0.65.0/lib  /nix/store/5nbpjp9rr2kr9ic0lc0yj7nzwncwgwwc-poppler-utils-0.65.0/bin
patching script interpreter paths in /nix/store/5nbpjp9rr2kr9ic0lc0yj7nzwncwgwwc-poppler-utils-0.65.0
checking for references to /build in /nix/store/5nbpjp9rr2kr9ic0lc0yj7nzwncwgwwc-poppler-utils-0.65.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/a7viyr2qfv5mcm2bl21q3nkqlx6k8ja4-poppler-utils-0.65.0-dev
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7viyr2qfv5mcm2bl21q3nkqlx6k8ja4-poppler-utils-0.65.0-dev/lib
patching script interpreter paths in /nix/store/a7viyr2qfv5mcm2bl21q3nkqlx6k8ja4-poppler-utils-0.65.0-dev
checking for references to /build in /nix/store/a7viyr2qfv5mcm2bl21q3nkqlx6k8ja4-poppler-utils-0.65.0-dev...
```
