From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3fs: 1.83 -> 1.84
Date: Wed, 11 Jul 2018 12:24:45 +0000
Message-ID: <43345.c404150335@nixpkgs.nixlore.dev>
In-Reply-To: <43345@nixpkgs.nixlore.dev>
References: <43345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43345#issuecomment-404150335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43345&attempt_id=26bc7ec6-b899-40df-91fa-f6b315e5c94a)

Attempted: s3fs

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84
shrinking /nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84/bin/s3fs
gzipping man pages under /nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84/bin
patching script interpreter paths in /nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84
checking for references to /build in /nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84...
/nix/store/bfwb7x7sd9plb2a02f62fbdd1kqz0m81-s3fs-fuse-1.84
```
