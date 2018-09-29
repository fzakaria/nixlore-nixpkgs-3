From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: fix clang build
Date: Sat, 29 Sep 2018 21:49:35 +0000
Message-ID: <47541.c425677747@nixpkgs.nixlore.dev>
In-Reply-To: <47541@nixpkgs.nixlore.dev>
References: <47541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47541#issuecomment-425677747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47541&attempt_id=adc91ff8-4b6a-409c-afc6-ebe67d8d578a)

Attempted: mosh

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2
shrinking /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2/bin/mosh-server
shrinking /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2/bin/mosh-client
gzipping man pages under /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2/bin
patching script interpreter paths in /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2
/nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2/bin/.mosh-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/dfxpmmv2knm19ky4kmxsn0a1iki2qixy-mosh-1.3.2...
```
