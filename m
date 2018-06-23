From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:24:02 +0000
Message-ID: <42409.c399633458@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399633458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=67056d8a-f8f3-4437-a3c3-8a16716be2c1)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7
shrinking /nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7/lib/libtorrent-rasterbar.so.9.0.0
shrinking /nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7/lib/python2.7/site-packages/libtorrent.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7
checking for references to /build in /nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7...
/nix/store/x5h7jcllghgvfkwrzny1wwj78hhx5xlq-libtorrent-rasterbar-1.1.7
```
