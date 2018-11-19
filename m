From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: 1.6.2 -> 1.7.0
Date: Mon, 19 Nov 2018 15:19:50 +0000
Message-ID: <50736.c439928759@nixpkgs.nixlore.dev>
In-Reply-To: <50736@nixpkgs.nixlore.dev>
References: <50736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50736#issuecomment-439928759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50736&attempt_id=db9bb70f-a1a3-445a-a5d5-0b57e80ecf3b)

Attempted: hunspell

Partial log (click to expand)
```
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/077yzz0mcfyrklgdzjimyqp4x1dlnl42-hunspell-1.7.0/lib
patching script interpreter paths in /nix/store/077yzz0mcfyrklgdzjimyqp4x1dlnl42-hunspell-1.7.0
checking for references to /build/ in /nix/store/077yzz0mcfyrklgdzjimyqp4x1dlnl42-hunspell-1.7.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/0bi8l8il7nfqd30qbg0grcxzljip03pc-hunspell-1.7.0-man
gzipping man pages under /nix/store/0bi8l8il7nfqd30qbg0grcxzljip03pc-hunspell-1.7.0-man/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0bi8l8il7nfqd30qbg0grcxzljip03pc-hunspell-1.7.0-man
checking for references to /build/ in /nix/store/0bi8l8il7nfqd30qbg0grcxzljip03pc-hunspell-1.7.0-man...
/nix/store/qdn3n1ic7kasmhk48761q3037j4mvrjz-hunspell-1.7.0-bin
```
