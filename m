From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.0.0 -> 8.0.2
Date: Sat, 31 Mar 2018 00:58:46 +0000
Message-ID: <38159.c377654227@nixpkgs.nixlore.dev>
In-Reply-To: <38159@nixpkgs.nixlore.dev>
References: <38159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38159#issuecomment-377654227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38159&attempt_id=d505c83d-1a04-417e-bf13-b79494de7d9d)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2
shrinking /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2/bin/zlib-flate
shrinking /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2/bin/qpdf
shrinking /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2/lib/libqpdf.so.21.0.2
gzipping man pages under /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2/lib  /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2/bin
patching script interpreter paths in /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2
checking for references to /build in /nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2...
/nix/store/ck7mhavin0im813rf4hawqswmrg47pc8-qpdf-8.0.2
```
