From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: init at 2.0.2
Date: Sun, 19 Aug 2018 15:13:49 +0000
Message-ID: <45294.c414134347@nixpkgs.nixlore.dev>
In-Reply-To: <45294@nixpkgs.nixlore.dev>
References: <45294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45294#issuecomment-414134347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45294&attempt_id=4c42f1ab-2662-4a3f-a228-accd4039aa0f)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2
shrinking /nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2/lib/libscsindir.so
shrinking /nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2/lib/libscsdir.so
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2/lib
patching script interpreter paths in /nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2
checking for references to /build in /nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2...
/nix/store/z0zaakcqj4afk90qsb7ydxbi40r32ayb-scs-2.0.2
```
