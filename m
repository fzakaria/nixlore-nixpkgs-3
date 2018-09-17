From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Mon, 17 Sep 2018 19:23:40 +0000
Message-ID: <46773.c422138748@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-422138748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46773&attempt_id=c1ecd8fc-6c97-4829-b4ea-219e899e5efb)

Attempted: pkgs.pkgsCross.mingwW64.brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6gnmlv02hka0hdfkyiim1809j92sk0rr-brotli-1.0.5-x86_64-pc-mingw32
shrinking RPATHs of ELF executables and libraries in /nix/store/dwwhixasf2cnvrfl245k745ygysq9y7s-brotli-1.0.5-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/9k60x6qpcid97j9f0lj6g66ikq0j7h1y-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/dwwhixasf2cnvrfl245k745ygysq9y7s-brotli-1.0.5-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/dwwhixasf2cnvrfl245k745ygysq9y7s-brotli-1.0.5-x86_64-pc-mingw32-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/gngp1rcw34jd488hapiss83vvq4bsm6z-brotli-1.0.5-x86_64-pc-mingw32-lib
x86_64-pc-mingw32-strip is /nix/store/9k60x6qpcid97j9f0lj6g66ikq0j7h1y-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/gngp1rcw34jd488hapiss83vvq4bsm6z-brotli-1.0.5-x86_64-pc-mingw32-lib/lib
patching script interpreter paths in /nix/store/gngp1rcw34jd488hapiss83vvq4bsm6z-brotli-1.0.5-x86_64-pc-mingw32-lib
/nix/store/6gnmlv02hka0hdfkyiim1809j92sk0rr-brotli-1.0.5-x86_64-pc-mingw32
```
