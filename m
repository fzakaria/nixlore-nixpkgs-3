From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: Fix missing desktop file
Date: Sat, 18 Aug 2018 01:32:16 +0000
Message-ID: <45288.c414023102@nixpkgs.nixlore.dev>
In-Reply-To: <45288@nixpkgs.nixlore.dev>
References: <45288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45288#issuecomment-414023102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45288&attempt_id=7c79172c-70e2-474a-9fd9-0dab3117d01f)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2
shrinking /nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2/bin/qbittorrent
gzipping man pages under /nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2/bin
patching script interpreter paths in /nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2
checking for references to /build in /nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2...
postPatchMkspecs
/nix/store/7n6sn7lghlkl64vskk2kps9q7wg9mb7q-qbittorrent-4.1.2
```
