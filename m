From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Crystal: 0.24.1 -> 0.24.2
Date: Sat, 26 May 2018 20:26:31 +0000
Message-ID: <41102.c392286135@nixpkgs.nixlore.dev>
In-Reply-To: <41102@nixpkgs.nixlore.dev>
References: <41102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41102#issuecomment-392286135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41102&attempt_id=8828bf78-16a8-402a-9736-c5c27773e22b)

Attempted: crystal

Partial log (click to expand)
```
clang -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
./bin/crystal docs src/docs_main.cr
--: git: command not found
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
./bin/crystal build --no-debug -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
installing
post-installation fixup
gzipping man pages under /nix/store/nk9as9dhnmdbndf69ygwh3yyy40xsv30-crystal-0.24.2/share/man/
patching script interpreter paths in /nix/store/nk9as9dhnmdbndf69ygwh3yyy40xsv30-crystal-0.24.2
/nix/store/nk9as9dhnmdbndf69ygwh3yyy40xsv30-crystal-0.24.2
```
