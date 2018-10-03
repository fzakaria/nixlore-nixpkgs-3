From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapfix: 1.1.2 -> 1.1.3
Date: Wed, 03 Oct 2018 12:16:31 +0000
Message-ID: <47743.c426615518@nixpkgs.nixlore.dev>
In-Reply-To: <47743@nixpkgs.nixlore.dev>
References: <47743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47743#issuecomment-426615518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47743&attempt_id=5ce47993-fecd-4a6b-b18b-f1512e69cb58)

Attempted: pcapfix

Partial log (click to expand)
```
install -pDm644 pcapfix.1 /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3/share/man/man1/pcapfix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3
shrinking /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3/bin/pcapfix
gzipping man pages under /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3/bin
patching script interpreter paths in /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3
checking for references to /build in /nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3...
/nix/store/4zgrx23w8iffw55lakwkl9l37mlaqbz0-pcapfix-1.1.3
```
