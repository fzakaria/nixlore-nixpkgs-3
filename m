From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disorderfs: 0.5.4 -> 0.5.5
Date: Sat, 10 Nov 2018 08:08:42 +0000
Message-ID: <50144.c437566835@nixpkgs.nixlore.dev>
In-Reply-To: <50144@nixpkgs.nixlore.dev>
References: <50144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50144#issuecomment-437566835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50144&attempt_id=39a8c640-c1d3-452c-9de3-7a1b3d562ff7)

Attempted: disorderfs

Partial log (click to expand)
```
install -m 644 disorderfs.1 /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5
shrinking /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5/bin/disorderfs
gzipping man pages under /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5/bin
patching script interpreter paths in /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5
checking for references to /build in /nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5...
/nix/store/k801l8s05sndhdvyrlx0cjaiif17clxz-disorderfs-0.5.5
```
