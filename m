From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bar: init at version 1.11.1
Date: Sat, 17 Mar 2018 19:17:41 +0000
Message-ID: <37035.c373945655@nixpkgs.nixlore.dev>
In-Reply-To: <37035@nixpkgs.nixlore.dev>
References: <37035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37035#issuecomment-373945655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37035&attempt_id=497d669a-091b-41d7-a064-b288192d2f60)

Attempted: bar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bar-1.11.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1
shrinking /nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1/bin/bar
gzipping man pages under /nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1/bin
patching script interpreter paths in /nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1
checking for references to /build in /nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1...
/nix/store/84n2m5rcq7sd5qfg0yr5234q3y84n6hy-bar-1.11.1
```
