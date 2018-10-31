From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Wed, 31 Oct 2018 14:56:57 +0000
Message-ID: <48771.c434719311@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-434719311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48771&attempt_id=64fe97a5-e2a1-4681-bd35-136e09bc1fd0)

Attempted: tests.containers-bridge, tests.containers-extra_veth, tests.containers-hosts, tests.containers-ipv4, tests.containers-ipv6, tests.containers-macvlans, tests.containers-physical_interfaces, tests.containers-restart_networking

The following builds were skipped because they don't evaluate on x86_64-linux: tests.containers-portforward, tests.containers-reloadable

Partial log (click to expand)
```
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/0gpjb3gwc254wknw2zp1mpijnd9blfx6-vm-test-run-containers-bridge
/nix/store/9knf9gai1agqkn2lpw2jr8bdxmdc58xv-vm-test-run-containers-bridge
/nix/store/wy74p6y1w22kccpv5f04r5bja1ykkmxq-vm-test-run-containers-hosts
/nix/store/brph1km9kdlvc66cdb0gghwb1iz83qmm-vm-test-run-containers-ipv4
/nix/store/alab36bvskqchz4z9n9njgyn5wxbzfqm-vm-test-run-containers-ipv6
/nix/store/881if2g4321ww87hdabn4xfsl85af0gy-vm-test-run-containers-macvlans
/nix/store/ariaa0c97967lz4lymjyxvw8j8931xhi-vm-test-run-containers-physical_interfaces
/nix/store/4wh3lc39gb2mvdyrpsvik3ra22zvh5lv-vm-test-run-containers-restart_networking
```
