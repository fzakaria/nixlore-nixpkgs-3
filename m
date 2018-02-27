From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Tue, 27 Feb 2018 00:23:44 +0000
Message-ID: <35622.c368700638@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-368700638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35622&attempt_id=f5cc5bea-bdf3-48ec-9e5a-5c2c9942c4fd)

Partial log (click to expand)
```
router: exit status 1
router: running command: ping -c 1 192.168.1.3
router: exit status 1
router: running command: ping -c 1 192.168.1.3
router: exit status 1
router: running command: ping -c 1 192.168.1.3
router: exit status 1
router: running command: ping -c 1 192.168.1.3
building of '/nix/store/h3w5244bm2fiw3dp06ssfwr4gj1g6sw8-vm-test-run-MACVLAN-Networking-Scripted.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/h3w5244bm2fiw3dp06ssfwr4gj1g6sw8-vm-test-run-MACVLAN-Networking-Scripted.drv' failed
```
