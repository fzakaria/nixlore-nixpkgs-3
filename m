From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 20:33:26 +0000
Message-ID: <41252.c393309195@nixpkgs.nixlore.dev>
In-Reply-To: <41252@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#issuecomment-393309195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41252&attempt_id=6227a6f4-2350-4779-b264-42cc37fcfe99)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1
shrinking /nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1/bin/qbittorrent
gzipping man pages under /nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1/bin
patching script interpreter paths in /nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1
checking for references to /build in /nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1...
postPatchMkspecs
/nix/store/0wpx62wfs6ih1gm5bajkym6gc53r4aqx-qbittorrent-4.1.1
```
