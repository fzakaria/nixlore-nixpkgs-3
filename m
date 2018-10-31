From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.14.0 -> 1.15.0
Date: Wed, 31 Oct 2018 19:50:57 +0000
Message-ID: <49548.c434824466@nixpkgs.nixlore.dev>
In-Reply-To: <49548@nixpkgs.nixlore.dev>
References: <49548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49548#issuecomment-434824466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49548&attempt_id=685c1679-2ef2-4711-a001-59f853f7cd26)

Attempted: c-ares

Partial log (click to expand)
```
make[1]: Leaving directory '/build/c-ares-1.15.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0
shrinking /nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0/lib/libcares.so.2.3.0
gzipping man pages under /nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0/lib
patching script interpreter paths in /nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0
checking for references to /build in /nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0...
/nix/store/j5cngyhb9y72jpk7cx40s0ky4mcag8x7-c-ares-1.15.0
```
