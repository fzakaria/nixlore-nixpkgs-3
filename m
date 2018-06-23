From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:34:10 +0000
Message-ID: <42409.c399634233@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399634233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=1d376127-6e43-4149-bee1-717479ac5141)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7
shrinking /nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7/lib/python2.7/site-packages/libtorrent.so
shrinking /nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7/lib/libtorrent-rasterbar.so.9.0.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7
checking for references to /build in /nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7...
/nix/store/3f76r4vka9sbvnlb3vl70fjjp0wy43d8-libtorrent-rasterbar-1.1.7
```
