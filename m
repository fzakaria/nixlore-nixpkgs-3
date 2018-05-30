From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 18:11:42 +0000
Message-ID: <41266.c393262938@nixpkgs.nixlore.dev>
In-Reply-To: <41266@nixpkgs.nixlore.dev>
References: <41266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41266#issuecomment-393262938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41266&attempt_id=e23c0199-95e0-417f-9697-9efc76ee8302)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1
shrinking /nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1/bin/qbittorrent
gzipping man pages under /nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1/bin
patching script interpreter paths in /nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1
checking for references to /build in /nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1...
postPatchMkspecs
/nix/store/96gr73fbwqjmbbqnhnv12y6517kjz2s0-qbittorrent-4.1.1
```
