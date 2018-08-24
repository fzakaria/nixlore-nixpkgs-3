From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.1.0 -> 8.2.1
Date: Fri, 24 Aug 2018 04:44:22 +0000
Message-ID: <45543.c415649444@nixpkgs.nixlore.dev>
In-Reply-To: <45543@nixpkgs.nixlore.dev>
References: <45543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45543#issuecomment-415649444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45543&attempt_id=f3e58efa-866a-43d2-a29c-f0ee594dcfe0)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1
shrinking /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1/bin/zlib-flate
shrinking /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1/bin/qpdf
shrinking /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1/lib/libqpdf.so.21.2.1
gzipping man pages under /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1/lib  /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1/bin
patching script interpreter paths in /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1
checking for references to /build in /nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1...
/nix/store/3d890bbhicvsyjbh7l846w69ki6ycfv2-qpdf-8.2.1
```
