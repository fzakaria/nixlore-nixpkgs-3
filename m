From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] givaro: 4.0.2 -> 4.0.4
Date: Sat, 17 Mar 2018 12:59:21 +0000
Message-ID: <36461.c373918278@nixpkgs.nixlore.dev>
In-Reply-To: <36461@nixpkgs.nixlore.dev>
References: <36461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36461#issuecomment-373918278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36461&attempt_id=d8ce53e8-4fe8-4ad6-86be-ebcb6f48712a)

Attempted: givaro

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4
shrinking /nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4/lib/libgivaro.so.9.0.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4/lib  /nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4/bin
patching script interpreter paths in /nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4
/nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4/bin/givaro-makefile: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4/bin/givaro-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4...
/nix/store/1j6xhy31rk4bk1c73x1h021p6vyjyklb-givaro-4.0.4
```
