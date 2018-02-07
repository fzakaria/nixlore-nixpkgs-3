From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs, spl: 0.7.5 -> 0.7.6
Date: Wed, 07 Feb 2018 22:12:31 +0000
Message-ID: <34713.c363928647@nixpkgs.nixlore.dev>
In-Reply-To: <34713@nixpkgs.nixlore.dev>
References: <34713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34713#issuecomment-363928647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34713&attempt_id=2c5d29fd-e334-4970-8e9f-1ba78402bf91)

Partial log (click to expand)
```
/nix/store/qhb40bgp2h6p1qac4azxaswr50yiw1rh-zfs-user-0.7.6-lib/libexec/zfs/zed.d/statechange-notify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/qhb40bgp2h6p1qac4azxaswr50yiw1rh-zfs-user-0.7.6-lib/libexec/zfs/zed.d/vdev_clear-led.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/qhb40bgp2h6p1qac4azxaswr50yiw1rh-zfs-user-0.7.6-lib/libexec/zfs/zed.d/vdev_attach-led.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/qhb40bgp2h6p1qac4azxaswr50yiw1rh-zfs-user-0.7.6-lib/libexec/zfs/zed.d/pool_import-led.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-zfs-user-0.7.6.drv-0 in /nix/store/qhb40bgp2h6p1qac4azxaswr50yiw1rh-zfs-user-0.7.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/yqbsxh3jz1yvgd1nfhpmm85rd4hp0csb-zfs-user-0.7.6-dev
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqbsxh3jz1yvgd1nfhpmm85rd4hp0csb-zfs-user-0.7.6-dev/lib 
patching script interpreter paths in /nix/store/yqbsxh3jz1yvgd1nfhpmm85rd4hp0csb-zfs-user-0.7.6-dev
checking for references to /tmp/nix-build-zfs-user-0.7.6.drv-0 in /nix/store/yqbsxh3jz1yvgd1nfhpmm85rd4hp0csb-zfs-user-0.7.6-dev...
```
