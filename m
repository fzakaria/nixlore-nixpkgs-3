From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:46:37 +0000
Message-ID: <42409.c399635442@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399635442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=b8162a67-70cf-4cdb-ad90-10852e7710e0)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/mkdir -p '/nix/store/d0m561l6f23dsa4r37v8f4is9jhg8yz5-libtorrent-rasterbar-1.1.7/lib/pkgconfig'
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c -m 644 libtorrent-rasterbar.pc '/nix/store/d0m561l6f23dsa4r37v8f4is9jhg8yz5-libtorrent-rasterbar-1.1.7/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libtorrent-rasterbar-1.1.7.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libtorrent-rasterbar-1.1.7.drv-0/source'
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0m561l6f23dsa4r37v8f4is9jhg8yz5-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/d0m561l6f23dsa4r37v8f4is9jhg8yz5-libtorrent-rasterbar-1.1.7
/nix/store/d0m561l6f23dsa4r37v8f4is9jhg8yz5-libtorrent-rasterbar-1.1.7
```
