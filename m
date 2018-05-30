From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Wed, 30 May 2018 23:45:42 +0000
Message-ID: <41285.c393354517@nixpkgs.nixlore.dev>
In-Reply-To: <41285@nixpkgs.nixlore.dev>
References: <41285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41285#issuecomment-393354517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41285&attempt_id=554c5fa3-e962-4c32-85a1-7f01c4fb7354)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/lib/libnfsidmap/nsswitch.so
shrinking /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/lib/libnfsidmap.so.1.0.0
gzipping man pages under /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/lib  /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/bin
patching script interpreter paths in /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2
/nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/bin/osd_login: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2/bin/start-statd: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2...
/nix/store/gz6syq7ajmyd49lx99wwhyjlxazphxcs-nfs-utils-2.3.2
```
