From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.28.2 -> 0.29.0
Date: Sun, 22 Jul 2018 21:20:48 +0000
Message-ID: <43977.c406897621@nixpkgs.nixlore.dev>
In-Reply-To: <43977@nixpkgs.nixlore.dev>
References: <43977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43977#issuecomment-406897621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43977&attempt_id=a8eb7461-8a1c-481d-89bb-06aefbe0208c)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0
shrinking /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0/lib  /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0
checking for references to /build in /nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0...
/nix/store/5r7840v3nnqb6w32hwgla4dykagbl1wd-mpv-0.29.0
```
