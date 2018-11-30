From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Fri, 30 Nov 2018 01:07:10 +0000
Message-ID: <48803.c443053025@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-443053025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=cea76e5c-0ab0-45fe-ba16-487309f0b82c)

Attempted: c-ares, ncurses, openssl, perl, proot, stdenv, zlib

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sa95f5njr6rglrk6y2sl06h6vpmyqjgl-proot-5.1.0.20171015/bin
patching script interpreter paths in /nix/store/sa95f5njr6rglrk6y2sl06h6vpmyqjgl-proot-5.1.0.20171015
checking for references to /build in /nix/store/sa95f5njr6rglrk6y2sl06h6vpmyqjgl-proot-5.1.0.20171015...
/nix/store/8r7ijp8iqkh6j2f6cw7kazjbsa7a256y-c-ares-1.15.0
/nix/store/9xhs46vn458874r7im4533d27dhdy6m0-ncurses-6.1
/nix/store/wprnsc7ifyhdk2iij43dblwf8xg73k2q-openssl-1.0.2p-bin
/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0
/nix/store/sa95f5njr6rglrk6y2sl06h6vpmyqjgl-proot-5.1.0.20171015
/nix/store/f2cjn7937v93q7kq1nxy42z7h2navq0m-stdenv-linux
/nix/store/q9kcy4r6fw5n2qmnpg4daf8injp7d64g-zlib-1.2.11
```
