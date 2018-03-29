From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.3 -> 17.11.5
Date: Thu, 29 Mar 2018 16:44:57 +0000
Message-ID: <38051.c377297752@nixpkgs.nixlore.dev>
In-Reply-To: <38051@nixpkgs.nixlore.dev>
References: <38051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38051#issuecomment-377297752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38051&attempt_id=5148d27b-74dd-4b65-9263-cc577d4014f4)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5/lib  /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5/bin  /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5/sbin
patching script interpreter paths in /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5
checking for references to /build in /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5...
moving /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5/sbin/* to /nix/store/kpn869z54bm58ib47qmv74lv01dfyp4f-slurm-17.11.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/915gf49m7vpv7jhxa5zscgl865ywjb4l-slurm-17.11.5-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/915gf49m7vpv7jhxa5zscgl865ywjb4l-slurm-17.11.5-dev
checking for references to /build in /nix/store/915gf49m7vpv7jhxa5zscgl865ywjb4l-slurm-17.11.5-dev...
```
