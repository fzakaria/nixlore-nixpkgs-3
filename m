From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: improve unit script drv naming
Date: Sat, 14 Jul 2018 17:29:42 +0000
Message-ID: <43534.c405037922@nixpkgs.nixlore.dev>
In-Reply-To: <43534@nixpkgs.nixlore.dev>
References: <43534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43534#issuecomment-405037922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43534&attempt_id=e7d06142-f296-4168-b858-eeaf51bed684)

Attempted: tests.gocd-server, tests.openldap, tests.firewall, tests.opensmtpd, tests.munin, tests.taskserver, tests.boot, tests.peerflix

The following builds were skipped because they don't evaluate on x86_64-linux: tests.flannel, tests.initrd-network

Partial log (click to expand)
```
error: the VM quit before connecting
the VM quit before connecting
cleaning up
killing server (pid 593)
killing client2 (pid 617)
killing client1 (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/kkynl75230ighsj5j0bg2ldp7gqad153-vm-test-run-taskserver.drv' failed with exit code 255
error: build of '/nix/store/cic0ys2fdy3j3y4cv75c4rcbhr6ji58m-vm-test-run-opensmtpd.drv', '/nix/store/kkynl75230ighsj5j0bg2ldp7gqad153-vm-test-run-taskserver.drv' failed
```
