From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldb: 1.1.31 -> 1.3.3
Date: Mon, 07 May 2018 10:03:47 +0000
Message-ID: <40096.c387019192@nixpkgs.nixlore.dev>
In-Reply-To: <40096@nixpkgs.nixlore.dev>
References: <40096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40096#issuecomment-387019192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40096&attempt_id=61d83fd4-7996-4ecd-87db-a80082e99440)

Attempted: ldb

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfcwyrnpnzmpxnd4c5hl2vnwhi0gkhn4-ldb-1.3.3/bin  /nix/store/bfcwyrnpnzmpxnd4c5hl2vnwhi0gkhn4-ldb-1.3.3/lib  /nix/store/bfcwyrnpnzmpxnd4c5hl2vnwhi0gkhn4-ldb-1.3.3/modules
patching script interpreter paths in /nix/store/bfcwyrnpnzmpxnd4c5hl2vnwhi0gkhn4-ldb-1.3.3
checking for references to /build in /nix/store/bfcwyrnpnzmpxnd4c5hl2vnwhi0gkhn4-ldb-1.3.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/hny8jj2hix4h3wslhwp1xp3ivwzn9rvq-ldb-1.3.3-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hny8jj2hix4h3wslhwp1xp3ivwzn9rvq-ldb-1.3.3-dev/lib
patching script interpreter paths in /nix/store/hny8jj2hix4h3wslhwp1xp3ivwzn9rvq-ldb-1.3.3-dev
checking for references to /build in /nix/store/hny8jj2hix4h3wslhwp1xp3ivwzn9rvq-ldb-1.3.3-dev...
/nix/store/bfcwyrnpnzmpxnd4c5hl2vnwhi0gkhn4-ldb-1.3.3
```
