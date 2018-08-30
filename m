From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 4.16.2018.08.03 -> 4.18.2018.08.31
Date: Thu, 30 Aug 2018 09:51:03 +0000
Message-ID: <45774.c417261017@nixpkgs.nixlore.dev>
In-Reply-To: <45774@nixpkgs.nixlore.dev>
References: <45774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45774#issuecomment-417261017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45774&attempt_id=653469e4-e5fe-40df-8188-8344a6fec88f)

Attempted: bcachefs-tools

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/sbin
patching script interpreter paths in /nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22
/nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/sbin/mkfs.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/sbin/fsck.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22...
moving /nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/sbin/* to /nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22/bin
/nix/store/jafq0fmslgvqihxp0dn6hrbfdyn8d1zp-bcachefs-tools-unstable-2018-08-22
```
