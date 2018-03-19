From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.utilmacros: 1.19.1 -> 1.19.2
Date: Mon, 19 Mar 2018 00:43:59 +0000
Message-ID: <37342.c374071893@nixpkgs.nixlore.dev>
In-Reply-To: <37342@nixpkgs.nixlore.dev>
References: <37342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37342#issuecomment-374071893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37342&attempt_id=f5e98b36-d6bd-4356-a9c2-e0d161182f4a)

Attempted: xorg.utilmacros

Partial log (click to expand)
```
rm -f /nix/store/6nxxnx1ga7h2ziigvsd2gid3673a5fa8-util-macros-1.19.2/share/aclocal/xorgversion.m4
make[2]: Leaving directory '/build/util-macros-1.19.2'
make[1]: Leaving directory '/build/util-macros-1.19.2'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6nxxnx1ga7h2ziigvsd2gid3673a5fa8-util-macros-1.19.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6nxxnx1ga7h2ziigvsd2gid3673a5fa8-util-macros-1.19.2
checking for references to /build in /nix/store/6nxxnx1ga7h2ziigvsd2gid3673a5fa8-util-macros-1.19.2...
/nix/store/6nxxnx1ga7h2ziigvsd2gid3673a5fa8-util-macros-1.19.2
```
