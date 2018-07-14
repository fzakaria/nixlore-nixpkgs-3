From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: improve unit script drv naming
Date: Sat, 14 Jul 2018 17:25:10 +0000
Message-ID: <43534.c405037652@nixpkgs.nixlore.dev>
In-Reply-To: <43534@nixpkgs.nixlore.dev>
References: <43534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43534#issuecomment-405037652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43534&attempt_id=e08eb0f9-ece4-4d33-87db-74aa81f4493c)

Attempted: tests.openldap, tests.firewall, tests.opensmtpd, tests.taskserver, tests.boot, tests.peerflix

The following builds were skipped because they don't evaluate on aarch64-linux: tests.gocd-server, tests.munin, tests.flannel, tests.initrd-network

Partial log (click to expand)
```
killing client2 (pid 653)
killing server (pid 627)
killing client1 (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/klhh62y9khzlyjld22afbdj07q6cf62y-vm-test-run-openldap
/nix/store/idyafiai5fjficg2jf61i0n4pv4zppi4-vm-test-run-firewall
/nix/store/m4dlzxc0164wlzwcwwav79inw1l2g072-vm-test-run-opensmtpd
/nix/store/wy3l2jjdn930blbsnhmiciifybginxbf-vm-test-run-taskserver
/nix/store/0pm68w3fkzff4q7kr8a02qkx9bnkz54z-vm-test-run-peerflix
```
