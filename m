From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Wed, 31 Oct 2018 14:57:15 +0000
Message-ID: <48771.c434719432@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-434719432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48771&attempt_id=45e68448-3936-4ee0-a2ee-e41d366a1b17)

Attempted: tests.containers-bridge, tests.containers-extra_veth, tests.containers-hosts, tests.containers-ipv4, tests.containers-ipv6, tests.containers-macvlans, tests.containers-physical_interfaces, tests.containers-restart_networking

The following builds were skipped because they don't evaluate on aarch64-linux: tests.containers-portforward, tests.containers-reloadable

Partial log (click to expand)
```
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rrp13j1h522ql20zf2pjk1fnw2fs4iyy-vm-test-run-containers-bridge
/nix/store/xw58ddc89phcmajb1r3vijnglmymclrg-vm-test-run-containers-bridge
/nix/store/22awk9ivdsg2psknyd27clj4vkn3s1af-vm-test-run-containers-hosts
/nix/store/fq2l4ssf5mc5kazf006vwn7dc0z23jzq-vm-test-run-containers-ipv4
/nix/store/szfrjjn15zmgv2j90378vv5fdw0ijzgq-vm-test-run-containers-ipv6
/nix/store/zi4dj1x1djgwjp4iy61klczzlif1qxhb-vm-test-run-containers-macvlans
/nix/store/cqffmqwxcvi6f88rkanlhrkzsdyk1dhx-vm-test-run-containers-physical_interfaces
/nix/store/cwm3d79d1j31dxcb6fxi0fyqlf09m7z7-vm-test-run-containers-restart_networking
```
