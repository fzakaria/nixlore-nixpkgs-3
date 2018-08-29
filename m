From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.3
Date: Wed, 29 Aug 2018 13:26:43 +0000
Message-ID: <45746.c416952659@nixpkgs.nixlore.dev>
In-Reply-To: <45746@nixpkgs.nixlore.dev>
References: <45746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45746#issuecomment-416952659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45746&attempt_id=f30a2ac3-3e1c-47e8-8067-75c98bcef341)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: running command: sync
machine# [    6.133121] grafana-server[522]: t=2018-08-29T13:26:40+0000 lvl=info msg="Executing migration" logger=migrator id="add index alert_notification org_id & name"[    6.142996] NET: Registered protocol family 17
machine#
machine: exit status 0
test script finished in 7.13s
cleaning up
killing machine (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/r7idbmpgz06llg01435kr42r2f8239w1-vm-test-run-grafana
```
