From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update bcachefs
Date: Wed, 17 Oct 2018 01:22:42 +0000
Message-ID: <48598.c430456175@nixpkgs.nixlore.dev>
In-Reply-To: <48598@nixpkgs.nixlore.dev>
References: <48598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48598#issuecomment-430456175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48598&attempt_id=ed8ab6fd-23c1-4d42-8be3-af8fdc3a9f34)

Attempted: bcachefs-tools

The following builds were skipped because they don't evaluate on aarch64-linux: linux_testing_bcachefs

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/sbin
patching script interpreter paths in /nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12
/nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/sbin/mkfs.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/sbin/fsck.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12...
moving /nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/sbin/* to /nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12/bin
/nix/store/h9bbf5h243db9ijgmg2sg1cjhw1zrkj4-bcachefs-tools-unstable-2018-10-12
```
