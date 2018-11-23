From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: Enable cross-compilation
Date: Fri, 23 Nov 2018 09:53:30 +0000
Message-ID: <50937.c441196560@nixpkgs.nixlore.dev>
In-Reply-To: <50937@nixpkgs.nixlore.dev>
References: <50937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50937#issuecomment-441196560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50937&attempt_id=8399f733-406a-4f59-90ee-ea4ab1289050)

Attempted: pkgsCross.aarch64-multiplatform.uriparser

Partial log (click to expand)
```
make[1]: Leaving directory '/build/uriparser-0.9.0/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0
shrinking /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0/bin/uriparse
shrinking /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0/lib/liburiparser.so.1.0.23
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0/lib  /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0/bin
patching script interpreter paths in /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0
checking for references to /build in /nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0...
/nix/store/3jzyr541jpjbsgys60gybjlvdbh3rab7-uriparser-0.9.0
```
