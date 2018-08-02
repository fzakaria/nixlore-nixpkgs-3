From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrentRasterbar: 1.1.7 -> 1.1.9
Date: Thu, 02 Aug 2018 07:08:29 +0000
Message-ID: <44335.c409828614@nixpkgs.nixlore.dev>
In-Reply-To: <44335@nixpkgs.nixlore.dev>
References: <44335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44335#issuecomment-409828614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44335&attempt_id=67aca9fa-1fe2-4b61-a9d5-1c87a81a987e)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9
shrinking /nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9/lib/python2.7/site-packages/libtorrent.so
shrinking /nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9/lib/libtorrent-rasterbar.so.9.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9/lib
patching script interpreter paths in /nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9
checking for references to /build in /nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9...
/nix/store/1xqasg8qn1rc9yi3rnfk6pnyggdybda6-libtorrent-rasterbar-1.1.9
```
