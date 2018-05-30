From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 22:55:44 +0000
Message-ID: <41252.c393345790@nixpkgs.nixlore.dev>
In-Reply-To: <41252@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#issuecomment-393345790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41252&attempt_id=4d3a5a9e-47e6-4c2a-b7b4-2a3ada2cb7c8)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1
shrinking /nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1/bin/qbittorrent
gzipping man pages under /nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1/bin
patching script interpreter paths in /nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1
checking for references to /build in /nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1...
postPatchMkspecs
/nix/store/b2rqg320hdblzb1jc6fxmlpg7v8vinsj-qbittorrent-4.1.1
```
