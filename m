From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.1 -> 4.1.2
Date: Tue, 14 Aug 2018 07:55:17 +0000
Message-ID: <45005.c412786625@nixpkgs.nixlore.dev>
In-Reply-To: <45005@nixpkgs.nixlore.dev>
References: <45005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45005#issuecomment-412786625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45005&attempt_id=43caf6cc-b72f-472d-ae0b-8fc97ef02f4e)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2
shrinking /nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2/bin/qbittorrent
gzipping man pages under /nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2/bin
patching script interpreter paths in /nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2
checking for references to /build in /nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2...
postPatchMkspecs
/nix/store/kvcydhgsyq0w4lg7nb550mrh78cpk49f-qbittorrent-4.1.2
```
