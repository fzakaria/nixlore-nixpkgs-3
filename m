From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: 2.3.3 -> 2.4.0
Date: Mon, 23 Jul 2018 12:30:09 +0000
Message-ID: <44008.c407041329@nixpkgs.nixlore.dev>
In-Reply-To: <44008@nixpkgs.nixlore.dev>
References: <44008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44008#issuecomment-407041329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44008&attempt_id=567f2875-fd5f-4b10-a20d-8d16cf33c1bf)

Attempted: tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0
shrinking /nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0/bin/.tig-wrapped
gzipping man pages under /nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0/bin
patching script interpreter paths in /nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0
checking for references to /build in /nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0...
/nix/store/fz8l20bra6mdc9ibc8p5ryia8pr2gf37-tig-2.4.0
```
