From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: Fix missing desktop file
Date: Sat, 18 Aug 2018 02:04:00 +0000
Message-ID: <45288.c414025234@nixpkgs.nixlore.dev>
In-Reply-To: <45288@nixpkgs.nixlore.dev>
References: <45288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45288#issuecomment-414025234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45288&attempt_id=ef2bc3df-f4e0-4922-a27e-878b79c1a2f1)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2
shrinking /nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2/bin/qbittorrent
gzipping man pages under /nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2/bin
patching script interpreter paths in /nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2
checking for references to /build in /nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2...
postPatchMkspecs
/nix/store/6m276dx2rqsvyyp5055v47b2diavafpa-qbittorrent-4.1.2
```
