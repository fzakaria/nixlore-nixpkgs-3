From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapfix: 1.1.1 -> 1.1.2
Date: Thu, 06 Sep 2018 22:55:27 +0000
Message-ID: <46223.c419267714@nixpkgs.nixlore.dev>
In-Reply-To: <46223@nixpkgs.nixlore.dev>
References: <46223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46223#issuecomment-419267714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46223&attempt_id=0584bc64-28fc-40ba-b8b3-8c5f8730bc45)

Attempted: pcapfix

Partial log (click to expand)
```
install -pDm644 pcapfix.1 /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2/share/man/man1/pcapfix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2
shrinking /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2/bin/pcapfix
gzipping man pages under /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2/bin
patching script interpreter paths in /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2
checking for references to /build in /nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2...
/nix/store/xa2x001mcpxklhg8jbxmj38wsv9b7iff-pcapfix-1.1.2
```
