From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 20181031 -> 0.1.0
Date: Wed, 28 Nov 2018 07:16:37 +0000
Message-ID: <51087.c442344446@nixpkgs.nixlore.dev>
In-Reply-To: <51087@nixpkgs.nixlore.dev>
References: <51087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51087#issuecomment-442344446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51087&attempt_id=711252cf-6775-426c-927a-b445368abb28)

Attempted: librepcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0
shrinking /nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0/bin/librepcb-cli
shrinking /nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0/bin/librepcb
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0/bin
patching script interpreter paths in /nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0
checking for references to /build in /nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/jssa7i931bmbmzczwv4czq15lw1pgnag-librepcb-0.1.0
```
