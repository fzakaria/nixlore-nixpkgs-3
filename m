From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Wed, 30 May 2018 23:44:28 +0000
Message-ID: <41285.c393354322@nixpkgs.nixlore.dev>
In-Reply-To: <41285@nixpkgs.nixlore.dev>
References: <41285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41285#issuecomment-393354322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41285&attempt_id=2ba727dd-f87a-49aa-8bc7-76e06eeaceda)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/lib/libnfsidmap/static.so
shrinking /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/lib/libnfsidmap/nsswitch.so
shrinking /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/lib/libnfsidmap.so.1.0.0
gzipping man pages under /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/lib  /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/bin
patching script interpreter paths in /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2
/nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/bin/osd_login: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2/bin/start-statd: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/80ykp8ybb24daz3f0cchm6jrnhpcmk2h-nfs-utils-2.3.2...
```
