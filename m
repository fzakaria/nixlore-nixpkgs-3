From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm-spank-x11: init at 0.2.5
Date: Sat, 10 Feb 2018 21:46:48 +0000
Message-ID: <32774.c364696660@nixpkgs.nixlore.dev>
In-Reply-To: <32774@nixpkgs.nixlore.dev>
References: <32774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32774#issuecomment-364696660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.32774&attempt_id=28d720fd-b20a-4e3a-9264-0b0b33e029cf)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5
shrinking /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5/bin/slurm-spank-x11
shrinking /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5/lib/x11.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5/lib  /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5/bin
patching script interpreter paths in /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5
checking for references to /build in /nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5...
/nix/store/b0sdchif6xp0dqmnqrrazbzmi04lfj71-slurm-spank-x11-0.2.5
```
