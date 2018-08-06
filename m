From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.04.14 -> 4.15.2018.08.03
Date: Mon, 06 Aug 2018 21:19:43 +0000
Message-ID: <44533.c410856455@nixpkgs.nixlore.dev>
In-Reply-To: <44533@nixpkgs.nixlore.dev>
References: <44533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44533#issuecomment-410856455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44533&attempt_id=0ce38e1e-dea9-4da4-a524-ee3dfbbd4d5b)

Attempted: bcachefs-tools

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/sbin
patching script interpreter paths in /nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21
/nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/sbin/mkfs.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/sbin/fsck.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21...
moving /nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/sbin/* to /nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21/bin
/nix/store/99s0gjjas30ms1rkj54s4l4y9ylh78x1-bcachefs-tools-unstable-2018-07-21
```
