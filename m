From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidoc: 3.10.1.1212 -> 3.10.4.1218
Date: Tue, 19 Jun 2018 15:21:47 +0000
Message-ID: <42243.c398438709@nixpkgs.nixlore.dev>
In-Reply-To: <42243@nixpkgs.nixlore.dev>
References: <42243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42243#issuecomment-398438709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42243&attempt_id=ba958f27-ed3d-4b1d-8d3a-8160c326e187)

Attempted: libdigidoc

Partial log (click to expand)
```
-- Installing: /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218/share/man/man1/cdigidoc.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218
shrinking /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218/lib/libdigidoc.so...
shrinking /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218/bin/cdigidoc
gzipping man pages under /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218/lib  /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218/bin
patching script interpreter paths in /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218
checking for references to /build in /nix/store/f5wgsfl12is3pb9ddhv4q2dn3ahw84jp-libdigidoc-3.10.4.1218...
```
