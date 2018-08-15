From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20180710 -> 20180815
Date: Wed, 15 Aug 2018 13:54:23 +0000
Message-ID: <45067.c413204578@nixpkgs.nixlore.dev>
In-Reply-To: <45067@nixpkgs.nixlore.dev>
References: <45067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45067#issuecomment-413204578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45067&attempt_id=ec121424-ba5e-4761-8310-1f28a3ad7ea9)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/bin/reduce_cubics
shrinking /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/bin/solve_legendre
shrinking /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/bin/solve_conic
shrinking /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/lib/libec.so.4.0.0
gzipping man pages under /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/lib  /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815/bin
patching script interpreter paths in /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815
checking for references to /build in /nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815...
/nix/store/n6hkbwwwcy3csk06cjl6ildkq4zqnxgy-eclib-20180815
```
