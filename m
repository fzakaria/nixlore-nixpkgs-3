From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fuse: 0.2.1 -> 0.3.1 | refactor | python3 support
Date: Sat, 15 Sep 2018 10:53:31 +0000
Message-ID: <46665.c421552132@nixpkgs.nixlore.dev>
In-Reply-To: <46665@nixpkgs.nixlore.dev>
References: <46665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46665#issuecomment-421552132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46665&attempt_id=5c64877e-9883-4b4b-9266-007d4f405e63)

Attempted: python2.pkgs.fuse, python3.pkgs.fuse

Partial log (click to expand)
```
/build/fuse-python-0.3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y7b8dn6vyrprp0pscmsmdg53wviz0h6z-python3.6-fuse-python-0.3.1
shrinking /nix/store/y7b8dn6vyrprp0pscmsmdg53wviz0h6z-python3.6-fuse-python-0.3.1/lib/python3.6/site-packages/fuseparts/_fuse.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7b8dn6vyrprp0pscmsmdg53wviz0h6z-python3.6-fuse-python-0.3.1/lib
patching script interpreter paths in /nix/store/y7b8dn6vyrprp0pscmsmdg53wviz0h6z-python3.6-fuse-python-0.3.1
checking for references to /build in /nix/store/y7b8dn6vyrprp0pscmsmdg53wviz0h6z-python3.6-fuse-python-0.3.1...
/nix/store/3819vz46jgjgx9g26iyp2i86l8bq5r8a-python2.7-fuse-python-0.3.1
/nix/store/y7b8dn6vyrprp0pscmsmdg53wviz0h6z-python3.6-fuse-python-0.3.1
```
