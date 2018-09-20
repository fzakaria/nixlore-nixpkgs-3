From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.6 -> 3.7
Date: Thu, 20 Sep 2018 19:53:13 +0000
Message-ID: <47044.c423311444@nixpkgs.nixlore.dev>
In-Reply-To: <47044@nixpkgs.nixlore.dev>
References: <47044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47044#issuecomment-423311444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47044&attempt_id=98fe7414-cec5-4f96-ba08-21e1852d9e98)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7
gzipping man pages under /nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7/bin
patching script interpreter paths in /nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7
/nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7...
/nix/store/1l0pxxw69cmd7jdqhjqhikmw0mvi85ka-googler-3.7
```
