From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 1.1.6 -> 1.1.7
Date: Wed, 02 May 2018 23:39:23 +0000
Message-ID: <39882.c386153732@nixpkgs.nixlore.dev>
In-Reply-To: <39882@nixpkgs.nixlore.dev>
References: <39882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39882#issuecomment-386153732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39882&attempt_id=1c8be309-8aa6-4f75-adfe-a731ac9c7e85)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/71gnpgazw99ypqka3qrh82870cbx7lch-libtorrent-rasterbar-1.1.7/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 libtorrent-rasterbar.pc '/nix/store/71gnpgazw99ypqka3qrh82870cbx7lch-libtorrent-rasterbar-1.1.7/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libtorrent-rasterbar-1.1.7.drv-0/libtorrent-libtorrent-1_1_7'
make[1]: Leaving directory '/private/tmp/nix-build-libtorrent-rasterbar-1.1.7.drv-0/libtorrent-libtorrent-1_1_7'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/71gnpgazw99ypqka3qrh82870cbx7lch-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/71gnpgazw99ypqka3qrh82870cbx7lch-libtorrent-rasterbar-1.1.7
/nix/store/71gnpgazw99ypqka3qrh82870cbx7lch-libtorrent-rasterbar-1.1.7
```
