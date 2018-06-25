From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fac: 1.1.0 -> 2.0.0
Date: Mon, 25 Jun 2018 14:46:04 +0000
Message-ID: <42566.c399977799@nixpkgs.nixlore.dev>
In-Reply-To: <42566@nixpkgs.nixlore.dev>
References: <42566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42566#issuecomment-399977799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42566&attempt_id=1c1f8e35-aafd-47f1-bbc5-e24ce5ab9749)

Attempted: fac

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yc3imhypnm2zc0pw5cg5bz9fyzkz8aac-fac-2.0.0-bin/bin
patching script interpreter paths in /nix/store/yc3imhypnm2zc0pw5cg5bz9fyzkz8aac-fac-2.0.0-bin
checking for references to /build in /nix/store/yc3imhypnm2zc0pw5cg5bz9fyzkz8aac-fac-2.0.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/33lqv1bjb839ipfna7vzi9xhsfd846hb-fac-2.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/33lqv1bjb839ipfna7vzi9xhsfd846hb-fac-2.0.0
/nix/store/33lqv1bjb839ipfna7vzi9xhsfd846hb-fac-2.0.0/share/go/src/github.com/mkchoi212/fac/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/33lqv1bjb839ipfna7vzi9xhsfd846hb-fac-2.0.0...
/nix/store/yc3imhypnm2zc0pw5cg5bz9fyzkz8aac-fac-2.0.0-bin
```
