From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: fix zsh completion
Date: Sun, 23 Sep 2018 18:12:54 +0000
Message-ID: <47234.c423835938@nixpkgs.nixlore.dev>
In-Reply-To: <47234@nixpkgs.nixlore.dev>
References: <47234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47234#issuecomment-423835938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47234&attempt_id=799ec410-8c7a-412f-9a03-7b5c79bcaf35)

Attempted: tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1
shrinking /nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1/bin/.tig-wrapped
gzipping man pages under /nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1/bin
patching script interpreter paths in /nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1
checking for references to /build in /nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1...
/nix/store/1flkh4fcjd812vcz8szfbanj16sgn8wp-tig-2.4.1
```
