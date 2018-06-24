From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sun, 24 Jun 2018 08:53:11 +0000
Message-ID: <42409.c399740328@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399740328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=aa92a917-d563-4001-82c8-38f757d001be)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/mkdir -p '/nix/store/vprbbw8yhhpqavg6qmxcgrz32ciga7lz-libtorrent-rasterbar-1.1.7/lib/pkgconfig'
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 libtorrent-rasterbar.pc '/nix/store/vprbbw8yhhpqavg6qmxcgrz32ciga7lz-libtorrent-rasterbar-1.1.7/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libtorrent-rasterbar-1.1.7.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libtorrent-rasterbar-1.1.7.drv-0/source'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vprbbw8yhhpqavg6qmxcgrz32ciga7lz-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/vprbbw8yhhpqavg6qmxcgrz32ciga7lz-libtorrent-rasterbar-1.1.7
/nix/store/vprbbw8yhhpqavg6qmxcgrz32ciga7lz-libtorrent-rasterbar-1.1.7
```
