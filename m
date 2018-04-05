From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.2 -> 1.28.3
Date: Thu, 05 Apr 2018 17:28:58 +0000
Message-ID: <38480.c379014509@nixpkgs.nixlore.dev>
In-Reply-To: <38480@nixpkgs.nixlore.dev>
References: <38480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38480#issuecomment-379014509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38480&attempt_id=d27dd2fb-d7d2-4fea-a2f2-36182011e7f9)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3
shrinking /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3/bin/busybox
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3/bin  /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3/sbin
patching script interpreter paths in /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3
checking for references to /tmp/nix-build-busybox-1.28.3.drv-0 in /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3...
moving /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3/sbin/* to /nix/store/6nqjpkjx09jrsybjvcs7qx4wzp5xhx08-busybox-1.28.3/bin
```
