From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] staging-18.03 merge
Date: Fri, 30 Mar 2018 13:36:21 +0000
Message-ID: <38054.c377525530@nixpkgs.nixlore.dev>
In-Reply-To: <38054@nixpkgs.nixlore.dev>
References: <38054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38054#issuecomment-377525530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38054&attempt_id=e9bbe766-d4a1-40e2-ae39-0c862e265c68)

Attempted: btrfs-progs, e2fsprogs

Partial log (click to expand)
```
shrinking /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1/bin/mkfs.btrfs
shrinking /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1/bin/btrfs
gzipping man pages under /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1/lib  /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1/bin
patching script interpreter paths in /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1
/nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1/bin/fsck.btrfs: interpreter directive changed from "/bin/sh -f" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -f"
checking for references to /build in /nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1...
/nix/store/9cma9bd3wvar7j57hnxx1ac0qrz3gysq-btrfs-progs-4.15.1
/nix/store/ky8rc5w5vyb0rm72iqp6rfj2gdzadgg3-e2fsprogs-1.44.1-bin
```
