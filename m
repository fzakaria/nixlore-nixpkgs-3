From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 04:15:54 +0000
Message-ID: <48602.c430483850@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430483850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=77a8d38e-7d8a-4471-a611-c62e96d96da9)

Attempted: pkgs.pkgsCross.mingwW64.brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/20bnilzrvsp94wwpawa4jbh531piwavx-brotli-1.0.6-x86_64-pc-mingw32
shrinking RPATHs of ELF executables and libraries in /nix/store/z0qblp9ga2pv30lq54fjbpcwyjg3h8bm-brotli-1.0.6-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/am08q2jfx8hjqaqn2pms1v66fka0nrq9-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/z0qblp9ga2pv30lq54fjbpcwyjg3h8bm-brotli-1.0.6-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/z0qblp9ga2pv30lq54fjbpcwyjg3h8bm-brotli-1.0.6-x86_64-pc-mingw32-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/wva7jrphphv4q2bvf8v2gxqm1x6qjjhc-brotli-1.0.6-x86_64-pc-mingw32-lib
x86_64-pc-mingw32-strip is /nix/store/am08q2jfx8hjqaqn2pms1v66fka0nrq9-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/wva7jrphphv4q2bvf8v2gxqm1x6qjjhc-brotli-1.0.6-x86_64-pc-mingw32-lib/lib
patching script interpreter paths in /nix/store/wva7jrphphv4q2bvf8v2gxqm1x6qjjhc-brotli-1.0.6-x86_64-pc-mingw32-lib
/nix/store/20bnilzrvsp94wwpawa4jbh531piwavx-brotli-1.0.6-x86_64-pc-mingw32
```
