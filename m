From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 16 -> 17
Date: Thu, 09 Aug 2018 01:04:47 +0000
Message-ID: <44786.c411603902@nixpkgs.nixlore.dev>
In-Reply-To: <44786@nixpkgs.nixlore.dev>
References: <44786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44786#issuecomment-411603902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44786&attempt_id=33290440-254d-49c1-963d-206ad8c426e4)

Attempted: efibootmgr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17
shrinking /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17/sbin/efibootmgr
shrinking /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17/sbin/efibootdump
gzipping man pages under /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17/sbin 
patching script interpreter paths in /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17
checking for references to /tmp/nix-build-efibootmgr-17.drv-0 in /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17...
moving /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17/sbin/* to /nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17/bin
/nix/store/dz16ni16snwmhzj0lb1r17bv26k8gcgp-efibootmgr-17
```
