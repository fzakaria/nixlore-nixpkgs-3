From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.8.0 -> 52.8.1
Date: Sat, 23 Jun 2018 19:08:30 +0000
Message-ID: <42449.c399701686@nixpkgs.nixlore.dev>
In-Reply-To: <42449@nixpkgs.nixlore.dev>
References: <42449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42449#issuecomment-399701686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42449&attempt_id=ec136f85-1d2d-4f62-a6d9-e84bd0cd3fdf)

Attempted: spidermonkey_52

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1
shrinking /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1/bin/js52
shrinking /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1/lib/libmozjs-52.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1/lib  /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1/bin
patching script interpreter paths in /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1
/nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1/bin/js52-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1...
/nix/store/i28z0ln8lcd8x22sg5qq74d5j5sz5ah9-spidermonkey-52.8.1
```
