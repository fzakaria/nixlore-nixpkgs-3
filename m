From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: improve unit script drv naming
Date: Wed, 08 Aug 2018 11:26:27 +0000
Message-ID: <43534.c411373667@nixpkgs.nixlore.dev>
In-Reply-To: <43534@nixpkgs.nixlore.dev>
References: <43534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43534#issuecomment-411373667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43534&attempt_id=55f032ea-0045-47d2-b3b0-0e2181aca285)

Attempted: tests.gocd-server, tests.openldap, tests.firewall, tests.opensmtpd, tests.munin, tests.taskserver, tests.boot, tests.peerflix

The following builds were skipped because they don't evaluate on x86_64-linux: tests.flannel, tests.initrd-network

Partial log (click to expand)
```
client1: running command: sync
client1: exit status 0
10 out of 10 tests succeeded
test script finished in 46.09s
cleaning up
killing server (pid 600)
killing client2 (pid 624)
killing client1 (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
