From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 4.17.1 -> 4.19
Date: Sat, 10 Nov 2018 14:28:20 +0000
Message-ID: <50175.c437587670@nixpkgs.nixlore.dev>
In-Reply-To: <50175@nixpkgs.nixlore.dev>
References: <50175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50175#issuecomment-437587670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50175&attempt_id=35e49125-ae25-4988-a3cd-72aed65e9fa3)

Attempted: btrfs-progs

Partial log (click to expand)
```
shrinking /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/bin/btrfs-map-logical
shrinking /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/bin/mkfs.btrfs
shrinking /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/bin/btrfs
gzipping man pages under /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/lib  /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/bin
patching script interpreter paths in /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19
/nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19/bin/fsck.btrfs: interpreter directive changed from "/bin/sh -f" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -f"
checking for references to /build in /nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19...
/nix/store/i46ypwp0bbrxb6vmjb0ilg6kwc2f2x28-btrfs-progs-4.19
```
