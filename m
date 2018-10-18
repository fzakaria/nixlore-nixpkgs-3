From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Thu, 18 Oct 2018 19:33:30 +0000
Message-ID: <48602.c431134178@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-431134178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=40cdc17b-ece3-4a95-b85a-b7548ed81426)

Attempted: boost, c-ares, curl, nghttp2, sqlite, zlib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xdzdnbakmsllcsps66a1cxa7a10s52xh-boost-1.67_0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xdzdnbakmsllcsps66a1cxa7a10s52xh-boost-1.67_0-dev
checking for references to /build in /nix/store/xdzdnbakmsllcsps66a1cxa7a10s52xh-boost-1.67_0-dev...
/nix/store/7x1ds6csf2s6ll2khmwdj6jib79w8f5s-boost-1.67_0
/nix/store/6mkaknm4k59rm54rr6gyi46m0gr17fpk-c-ares-1.14.0
/nix/store/l79231xpicd0v9wnjhagkpf9mim29aqd-curl-7.61.1-bin
/nix/store/5c92dwkn70r3b3ig2mdyxfqkgjplisvm-nghttp2-1.32.0-bin
/nix/store/ppzfyf6d0h3xsmhh0n2v6zlq6fi7d83n-sqlite-3.24.0-bin
/nix/store/x0aj2fsd3hskn1fckk3w4b8bl6mx8m1s-zlib-1.2.11
```
