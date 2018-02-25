From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.4.2 -> 1.5.1
Date: Sun, 25 Feb 2018 16:12:45 +0000
Message-ID: <35550.c368321685@nixpkgs.nixlore.dev>
In-Reply-To: <35550@nixpkgs.nixlore.dev>
References: <35550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35550#issuecomment-368321685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35550&attempt_id=b7cf9f8a-242d-4429-b30a-5d35500b23fb)

Partial log (click to expand)
```
a - minifont.o
nasm -f macho64 routines-x86-64bit.asm -o routines-x86-64bit.o
clang -g -m64 -c main.c
clang -m64 -lm BMPGraphing64.a BMP64.a routines-x86-64bit.o main.o  -o bandwidth-mac64
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c819yxcsn92s8bhws9sxqldcvj9pkakn-bandwidth-1.5.1/bin
patching script interpreter paths in /nix/store/c819yxcsn92s8bhws9sxqldcvj9pkakn-bandwidth-1.5.1
/nix/store/c819yxcsn92s8bhws9sxqldcvj9pkakn-bandwidth-1.5.1
```
