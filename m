From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 1.1.6 -> 1.1.7
Date: Wed, 02 May 2018 23:26:51 +0000
Message-ID: <39882.c386151708@nixpkgs.nixlore.dev>
In-Reply-To: <39882@nixpkgs.nixlore.dev>
References: <39882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39882#issuecomment-386151708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39882&attempt_id=70e3cb56-038f-46dd-ac29-4e878e058902)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libtorrent-libtorrent-1_1_7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7
shrinking /nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7/lib/libtorrent-rasterbar.so.9.0.0
shrinking /nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7/lib/python2.7/site-packages/libtorrent.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7
checking for references to /build in /nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7...
/nix/store/gx2wcv4gz3mnb6syfxj5cr801rskj1gz-libtorrent-rasterbar-1.1.7
```
