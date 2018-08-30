From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 4.16.2018.08.03 -> 4.18.2018.08.31
Date: Thu, 30 Aug 2018 09:51:15 +0000
Message-ID: <45774.c417261093@nixpkgs.nixlore.dev>
In-Reply-To: <45774@nixpkgs.nixlore.dev>
References: <45774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45774#issuecomment-417261093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45774&attempt_id=9128ef1c-6733-4d07-9016-8c7ac7ad8f37)

Attempted: bcachefs-tools

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/sbin
patching script interpreter paths in /nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22
/nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/sbin/fsck.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/sbin/mkfs.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22...
moving /nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/sbin/* to /nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22/bin
/nix/store/sf6m7x3m4vr8x69rqz4vj65nx8xc85c0-bcachefs-tools-unstable-2018-08-22
```
