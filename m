From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 4.14.1 -> 4.15.1
Date: Mon, 26 Feb 2018 01:54:48 +0000
Message-ID: <35582.c368368377@nixpkgs.nixlore.dev>
In-Reply-To: <35582@nixpkgs.nixlore.dev>
References: <35582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35582#issuecomment-368368377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35582&attempt_id=4629a831-7cc5-46ab-aff3-837ba020a23c)

Partial log (click to expand)
```
shrinking /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/bin/btrfs-find-root
shrinking /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/bin/btrfs-map-logical
shrinking /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/lib/libbtrfs.so.0.1
gzipping man pages under /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/lib  /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/bin 
patching script interpreter paths in /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1
/nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1/bin/fsck.btrfs: interpreter directive changed from "/bin/sh -f" to "/nix/store/7a4n7n43ncr78pqn9zm40z5zzfp4pg2b-bash-4.4-p12/bin/sh -f"
checking for references to /tmp/nix-build-btrfs-progs-4.15.1.drv-0 in /nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1...
/nix/store/nyx8bzdi50kz4l2d1fvn0zhhbi4qprnb-btrfs-progs-4.15.1
```
