From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.2 -> 4.1.3
Date: Wed, 19 Sep 2018 21:54:00 +0000
Message-ID: <46917.c422971552@nixpkgs.nixlore.dev>
In-Reply-To: <46917@nixpkgs.nixlore.dev>
References: <46917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46917#issuecomment-422971552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46917&attempt_id=59fe0eb5-40d4-42aa-ba49-0b3b6bf3b9f2)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3
shrinking /nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3/bin/qbittorrent
gzipping man pages under /nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3/bin
patching script interpreter paths in /nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3
checking for references to /build in /nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3...
postPatchMkspecs
/nix/store/lah5ib7h69kdhxvx25k8nb00lh2v8zgn-qbittorrent-4.1.3
```
