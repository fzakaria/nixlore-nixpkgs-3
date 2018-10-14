From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.3 -> 0.2.8
Date: Sun, 14 Oct 2018 00:28:47 +0000
Message-ID: <48350.c429586390@nixpkgs.nixlore.dev>
In-Reply-To: <48350@nixpkgs.nixlore.dev>
References: <48350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48350#issuecomment-429586390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48350&attempt_id=7536da95-8f64-427b-a837-b4a2de4e3215)

Attempted: libtoxcore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8
shrinking /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8/bin/tox-bootstrapd
shrinking /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8/bin/DHT_bootstrap
shrinking /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8/lib/libtoxcore.so.2.8.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8/lib  /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8/bin
patching script interpreter paths in /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8
checking for references to /build in /nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8...
/nix/store/km4wzjmywz0rvc3fbk8f9g5r509f2w50-libtoxcore-0.2.8
```
