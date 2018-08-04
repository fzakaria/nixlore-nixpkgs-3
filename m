From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrent: 20161212 -> 0.13.7, rtorrent: 20161023 -> 0.9.7
Date: Sat, 04 Aug 2018 15:27:23 +0000
Message-ID: <44455.c410457045@nixpkgs.nixlore.dev>
In-Reply-To: <44455@nixpkgs.nixlore.dev>
References: <44455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44455#issuecomment-410457045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44455&attempt_id=d6f93c55-eedc-4ea2-b712-6cfcd14ee7a5)

Attempted: rtorrent

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7
shrinking /nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7/bin/rtorrent
gzipping man pages under /nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7/bin
patching script interpreter paths in /nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7
checking for references to /build in /nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7...
/nix/store/jjy57azsaryjhs4zw7y0pwci6z0yc230-rtorrent-0.9.7
```
