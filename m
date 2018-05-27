From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Sun, 27 May 2018 00:46:25 +0000
Message-ID: <41123.c392297250@nixpkgs.nixlore.dev>
In-Reply-To: <41123@nixpkgs.nixlore.dev>
References: <41123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41123#issuecomment-392297250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41123&attempt_id=287fbae3-0770-4313-b8e5-6271215f11d2)

Attempted: bind

Partial log (click to expand)
```
gzipping man pages under /nix/store/aqg7n72w2f5hh5a3dldx28n0br6fqm08-bind-9.13.0-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/aqg7n72w2f5hh5a3dldx28n0br6fqm08-bind-9.13.0-man
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w68098zx08abg9vdyh4lsm14synszxl9-bind-9.13.0-dnsutils/bin
patching script interpreter paths in /nix/store/w68098zx08abg9vdyh4lsm14synszxl9-bind-9.13.0-dnsutils
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4v8q6qmj511djwcjjqbx8kxz1i8xngm1-bind-9.13.0-host/bin
patching script interpreter paths in /nix/store/4v8q6qmj511djwcjjqbx8kxz1i8xngm1-bind-9.13.0-host
/nix/store/93ldx7ciya2ffrp57c9lhlipfcrpi2nc-bind-9.13.0
```
