From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 18:29:24 +0000
Message-ID: <42409.c399699229@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399699229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=48824edc-849a-495b-b7ed-7827c6bdfeea)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7
shrinking /nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7/lib/libtorrent-rasterbar.so.9.0.0
shrinking /nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7/lib/python2.7/site-packages/libtorrent.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7
checking for references to /build in /nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7...
/nix/store/k7k6r5qpkii8941dfwin3i4ixcpywblm-libtorrent-rasterbar-1.1.7
```
