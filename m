From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: various fixes for extraPools
Date: Sat, 16 Jun 2018 07:47:56 +0000
Message-ID: <42091.c397795006@nixpkgs.nixlore.dev>
In-Reply-To: <42091@nixpkgs.nixlore.dev>
References: <42091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42091#issuecomment-397795006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42091&attempt_id=0f3eaf9f-e809-426f-8e78-baf792b8200e)

Attempted: zfs

Partial log (click to expand)
```
shrinking /nix/store/p5mr8zpy6cr4nk5ricmy2xpriix1lhqb-zfs-user-0.7.9-lib/lib/libzfs.so.2.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p5mr8zpy6cr4nk5ricmy2xpriix1lhqb-zfs-user-0.7.9-lib/lib
patching script interpreter paths in /nix/store/p5mr8zpy6cr4nk5ricmy2xpriix1lhqb-zfs-user-0.7.9-lib
checking for references to /build in /nix/store/p5mr8zpy6cr4nk5ricmy2xpriix1lhqb-zfs-user-0.7.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/qqs4rhp39v34rf6w2bbz7dv4lnvw0vwh-zfs-user-0.7.9-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqs4rhp39v34rf6w2bbz7dv4lnvw0vwh-zfs-user-0.7.9-dev/lib
patching script interpreter paths in /nix/store/qqs4rhp39v34rf6w2bbz7dv4lnvw0vwh-zfs-user-0.7.9-dev
checking for references to /build in /nix/store/qqs4rhp39v34rf6w2bbz7dv4lnvw0vwh-zfs-user-0.7.9-dev...
```
