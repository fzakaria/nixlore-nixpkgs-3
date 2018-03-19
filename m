From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src: 1.17 -> 1.18
Date: Mon, 19 Mar 2018 02:05:10 +0000
Message-ID: <37355.c374080554@nixpkgs.nixlore.dev>
In-Reply-To: <37355@nixpkgs.nixlore.dev>
References: <37355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37355#issuecomment-374080554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37355&attempt_id=9c71eb9f-8952-4e7e-92b6-993f7bae6b66)

Attempted: src

Partial log (click to expand)
```
install src "/nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18/bin"
install -m644 src.1 "/nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18/share/man/man1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18
gzipping man pages under /nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18/bin
patching script interpreter paths in /nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18
checking for references to /build in /nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18...
/nix/store/d108rgh08vgl4y5il7yjz8g1lrzr1cy1-src-1.18
```
