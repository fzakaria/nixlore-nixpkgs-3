From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.6 -> 1.5.7
Date: Sat, 31 Mar 2018 10:25:06 +0000
Message-ID: <38201.c377682941@nixpkgs.nixlore.dev>
In-Reply-To: <38201@nixpkgs.nixlore.dev>
References: <38201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38201#issuecomment-377682941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38201&attempt_id=d5cb8b0f-334c-4036-947d-b6e515777204)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7
shrinking /nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7/bin/memcached
gzipping man pages under /nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7/bin
patching script interpreter paths in /nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7
checking for references to /build in /nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7...
/nix/store/mkaiblx8rmxg196cx0zav38kmask6vjy-memcached-1.5.7
```
