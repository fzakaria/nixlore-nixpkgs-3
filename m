From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.1 -> 4.1.2
Date: Tue, 14 Aug 2018 07:51:33 +0000
Message-ID: <45005.c412785693@nixpkgs.nixlore.dev>
In-Reply-To: <45005@nixpkgs.nixlore.dev>
References: <45005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45005#issuecomment-412785693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45005&attempt_id=a879e324-2e8a-4f37-b904-9a058c1c5844)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2
shrinking /nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2/bin/qbittorrent
gzipping man pages under /nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2/bin
patching script interpreter paths in /nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2
checking for references to /build in /nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2...
postPatchMkspecs
/nix/store/27d620wmw7p2cmqbhv3wrhgik4dxpa2a-qbittorrent-4.1.2
```
