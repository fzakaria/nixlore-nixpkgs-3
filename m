From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.04.14 -> 4.15.2018.08.03
Date: Mon, 06 Aug 2018 21:20:20 +0000
Message-ID: <44533.c410856574@nixpkgs.nixlore.dev>
In-Reply-To: <44533@nixpkgs.nixlore.dev>
References: <44533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44533#issuecomment-410856574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44533&attempt_id=37608bbb-0cfd-472a-b248-165678332942)

Attempted: bcachefs-tools

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/sbin
patching script interpreter paths in /nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21
/nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/etc/initramfs-tools/scripts/local-premount/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/etc/initramfs-tools/hooks/bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/sbin/mkfs.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/sbin/fsck.bcachefs: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21...
moving /nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/sbin/* to /nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21/bin
/nix/store/x7vmyn099hq3vglz4zvwprjlpqma6qqq-bcachefs-tools-unstable-2018-07-21
```
