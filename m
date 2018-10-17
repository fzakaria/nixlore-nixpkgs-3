From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 03:58:14 +0000
Message-ID: <48602.c430481302@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430481302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=e1dc7be8-f5e9-4de7-8f44-d494be3fd793)

Attempted: pkgs.pkgsCross.mingwW64.brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/raf5r5k3nhqxr2n4llrnfj4haqw1a3w2-brotli-1.0.6-x86_64-pc-mingw32
shrinking RPATHs of ELF executables and libraries in /nix/store/lwh8p29isd7jiiy2hs2q9y7nx6d4qmc5-brotli-1.0.6-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/q073j70skadl5dvnrhnxx00dzq60z1aq-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/lwh8p29isd7jiiy2hs2q9y7nx6d4qmc5-brotli-1.0.6-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/lwh8p29isd7jiiy2hs2q9y7nx6d4qmc5-brotli-1.0.6-x86_64-pc-mingw32-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/90dbh4ivyg5w9p2304fywhscq4jkf47j-brotli-1.0.6-x86_64-pc-mingw32-lib
x86_64-pc-mingw32-strip is /nix/store/q073j70skadl5dvnrhnxx00dzq60z1aq-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/90dbh4ivyg5w9p2304fywhscq4jkf47j-brotli-1.0.6-x86_64-pc-mingw32-lib/lib
patching script interpreter paths in /nix/store/90dbh4ivyg5w9p2304fywhscq4jkf47j-brotli-1.0.6-x86_64-pc-mingw32-lib
/nix/store/raf5r5k3nhqxr2n4llrnfj4haqw1a3w2-brotli-1.0.6-x86_64-pc-mingw32
```
