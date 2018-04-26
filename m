From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monetdb: init at 11.29.3
Date: Thu, 26 Apr 2018 20:18:39 +0000
Message-ID: <39306.c384775902@nixpkgs.nixlore.dev>
In-Reply-To: <39306@nixpkgs.nixlore.dev>
References: <39306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39306#issuecomment-384775902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39306&attempt_id=490db7af-bae5-4ad4-8936-904c1d1faf26)

Attempted: monetdb

Partial log (click to expand)
```
shrinking /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/bin/tachograph
shrinking /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/bin/tomograph
shrinking /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/bin/mserver5
shrinking /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/bin/monetdb
shrinking /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/bin/monetdbd
gzipping man pages under /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/lib  /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3/bin
patching script interpreter paths in /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3
checking for references to /build in /nix/store/6nx0y15k2fm27659cil0d45d4svb36xw-monetdb-11.29.3...
```
