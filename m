From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.1 -> 1.28.2
Date: Wed, 28 Mar 2018 15:17:45 +0000
Message-ID: <38004.c376924813@nixpkgs.nixlore.dev>
In-Reply-To: <38004@nixpkgs.nixlore.dev>
References: <38004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38004#issuecomment-376924813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38004&attempt_id=71ed163c-745e-400e-bb6c-1435ff1af2cd)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2
shrinking /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2/bin/busybox
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2/bin  /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2/sbin
patching script interpreter paths in /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2
checking for references to /tmp/nix-build-busybox-1.28.2.drv-0 in /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2...
moving /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2/sbin/* to /nix/store/0mrrc1kdkrs6aymxqrx92n8bpi2ppd8h-busybox-1.28.2/bin
```
