From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 4.17.1 -> 4.19
Date: Sat, 10 Nov 2018 14:27:27 +0000
Message-ID: <50175.c437587608@nixpkgs.nixlore.dev>
In-Reply-To: <50175@nixpkgs.nixlore.dev>
References: <50175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50175#issuecomment-437587608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50175&attempt_id=152386d7-caf5-4771-860d-a8c00bd3bbe0)

Attempted: btrfs-progs

Partial log (click to expand)
```
shrinking /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/bin/btrfs-find-root
shrinking /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/bin/btrfstune
shrinking /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/bin/btrfs
gzipping man pages under /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/lib  /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/bin
patching script interpreter paths in /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19
/nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19/bin/fsck.btrfs: interpreter directive changed from "/bin/sh -f" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -f"
checking for references to /build in /nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19...
/nix/store/ni91x9vngrz12gw7j12xki2nvhqf3k7b-btrfs-progs-4.19
```
