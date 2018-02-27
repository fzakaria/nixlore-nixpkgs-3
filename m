From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.8.2 -> 0.8.3
Date: Tue, 27 Feb 2018 08:46:47 +0000
Message-ID: <35833.c368789776@nixpkgs.nixlore.dev>
In-Reply-To: <35833@nixpkgs.nixlore.dev>
References: <35833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35833#issuecomment-368789776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35833&attempt_id=ad3304b8-20f2-45a3-9c80-c55b9e7fcec7)

Partial log (click to expand)
```
shrinking /nix/store/mdk1bgdsz8vjs7qj9g2y0c9wzwa9lp6z-restic-0.8.3-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/mdk1bgdsz8vjs7qj9g2y0c9wzwa9lp6z-restic-0.8.3-bin/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdk1bgdsz8vjs7qj9g2y0c9wzwa9lp6z-restic-0.8.3-bin/bin 
patching script interpreter paths in /nix/store/mdk1bgdsz8vjs7qj9g2y0c9wzwa9lp6z-restic-0.8.3-bin
checking for references to /tmp/nix-build-restic-0.8.3.drv-0 in /nix/store/mdk1bgdsz8vjs7qj9g2y0c9wzwa9lp6z-restic-0.8.3-bin...
cannot find section .dynamic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/mdk1bgdsz8vjs7qj9g2y0c9wzwa9lp6z-restic-0.8.3-bin
```
