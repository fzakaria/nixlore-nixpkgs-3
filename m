From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 20:38:17 +0000
Message-ID: <41252.c393310743@nixpkgs.nixlore.dev>
In-Reply-To: <41252@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#issuecomment-393310743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41252&attempt_id=6d38e632-d897-4689-9c95-1cd53b90a311)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1
shrinking /nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1/bin/qbittorrent
gzipping man pages under /nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1/bin
patching script interpreter paths in /nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1
checking for references to /build in /nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1...
postPatchMkspecs
/nix/store/awxq7y2krci5jzkwlhmzxcy5qnx0yy9h-qbittorrent-4.1.1
```
