From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.0.2 -> 8.1.0
Date: Wed, 27 Jun 2018 23:34:35 +0000
Message-ID: <42684.c400863069@nixpkgs.nixlore.dev>
In-Reply-To: <42684@nixpkgs.nixlore.dev>
References: <42684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42684#issuecomment-400863069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42684&attempt_id=c642697d-1d9f-4c72-ba4b-42243386fb65)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0
shrinking /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0/bin/zlib-flate
shrinking /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0/bin/qpdf
shrinking /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0/lib/libqpdf.so.21.1.0
gzipping man pages under /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0/lib  /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0/bin
patching script interpreter paths in /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0
checking for references to /build in /nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0...
/nix/store/lz47lav6za7b52vwarkqgmrrzj165zsl-qpdf-8.1.0
```
