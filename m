From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: Add support for macOS
Date: Thu, 12 Jul 2018 18:56:32 +0000
Message-ID: <43415.c404615249@nixpkgs.nixlore.dev>
In-Reply-To: <43415@nixpkgs.nixlore.dev>
References: <43415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43415#issuecomment-404615249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43415&attempt_id=a7fd09f0-7215-4839-ac89-c1f6b40bc499)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/17l6q4ck09ilr2gkdjs8m3sl8nx76ldv-termite-13/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/17l6q4ck09ilr2gkdjs8m3sl8nx76ldv-termite-13/bin
patching script interpreter paths in /nix/store/17l6q4ck09ilr2gkdjs8m3sl8nx76ldv-termite-13
checking for references to /build in /nix/store/17l6q4ck09ilr2gkdjs8m3sl8nx76ldv-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/mmzqcwqdsw2vhw2y3w4qwaananvqvqwi-termite-13-terminfo
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mmzqcwqdsw2vhw2y3w4qwaananvqvqwi-termite-13-terminfo
checking for references to /build in /nix/store/mmzqcwqdsw2vhw2y3w4qwaananvqvqwi-termite-13-terminfo...
/nix/store/17l6q4ck09ilr2gkdjs8m3sl8nx76ldv-termite-13
```
