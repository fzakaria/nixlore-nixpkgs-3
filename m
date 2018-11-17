From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: incorporate 4k-alignment option patch
Date: Sat, 17 Nov 2018 15:43:51 +0000
Message-ID: <49200.c439626311@nixpkgs.nixlore.dev>
In-Reply-To: <49200@nixpkgs.nixlore.dev>
References: <49200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49200#issuecomment-439626311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49200&attempt_id=ef916cb2-c0e4-4674-a416-da0803e98c04)

Attempted: squashfsTools

Partial log (click to expand)
```
cp unsquashfs /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev
shrinking /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev/bin/unsquashfs
shrinking /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev/bin/mksquashfs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev/bin
patching script interpreter paths in /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev
checking for references to /build in /nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev...
/nix/store/4vsrv7shf98k3gqw8krmx4nfhr9rjmcv-squashfs-4.4dev
```
