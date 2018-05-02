From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 1.1.6 -> 1.1.7
Date: Wed, 02 May 2018 23:34:40 +0000
Message-ID: <39882.c386152955@nixpkgs.nixlore.dev>
In-Reply-To: <39882@nixpkgs.nixlore.dev>
References: <39882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39882#issuecomment-386152955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39882&attempt_id=64a05e97-aaa6-4c57-bd5a-1955a23b2d35)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libtorrent-libtorrent-1_1_7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7
shrinking /nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7/lib/python2.7/site-packages/libtorrent.so
shrinking /nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7/lib/libtorrent-rasterbar.so.9.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7/lib
patching script interpreter paths in /nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7
checking for references to /build in /nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7...
/nix/store/zwmqys0njr874za001a38lx6xnaz63q1-libtorrent-rasterbar-1.1.7
```
