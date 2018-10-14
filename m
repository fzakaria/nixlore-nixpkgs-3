From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrentRasterbar: 1.1.9 -> 1.1.10
Date: Sun, 14 Oct 2018 13:23:35 +0000
Message-ID: <48402.c429626189@nixpkgs.nixlore.dev>
In-Reply-To: <48402@nixpkgs.nixlore.dev>
References: <48402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48402#issuecomment-429626189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48402&attempt_id=19297f6b-5cd9-4ac9-8089-6f36947c1d18)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qaxcqamqikwnldy9dg4jpv03cghl6aii-libtorrent-rasterbar-1.1.10-dev/lib
patching script interpreter paths in /nix/store/qaxcqamqikwnldy9dg4jpv03cghl6aii-libtorrent-rasterbar-1.1.10-dev
checking for references to /build in /nix/store/qaxcqamqikwnldy9dg4jpv03cghl6aii-libtorrent-rasterbar-1.1.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/knipvh89ici8d3y6rm3s3fb9qmd8770y-libtorrent-rasterbar-1.1.10-python
shrinking /nix/store/knipvh89ici8d3y6rm3s3fb9qmd8770y-libtorrent-rasterbar-1.1.10-python/lib/python2.7/site-packages/libtorrent.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/knipvh89ici8d3y6rm3s3fb9qmd8770y-libtorrent-rasterbar-1.1.10-python/lib
patching script interpreter paths in /nix/store/knipvh89ici8d3y6rm3s3fb9qmd8770y-libtorrent-rasterbar-1.1.10-python
checking for references to /build in /nix/store/knipvh89ici8d3y6rm3s3fb9qmd8770y-libtorrent-rasterbar-1.1.10-python...
/nix/store/azl86cfbfprmsxs8crnl8nwfi1vh0y0x-libtorrent-rasterbar-1.1.10
```
