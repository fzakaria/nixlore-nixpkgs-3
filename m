From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: per-interface port options
Date: Tue, 03 Jul 2018 14:25:00 +0000
Message-ID: <41222.c402175827@nixpkgs.nixlore.dev>
In-Reply-To: <41222@nixpkgs.nixlore.dev>
References: <41222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41222#issuecomment-402175827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41222&attempt_id=15e63dbe-d3a9-4e83-94ec-4e586b911077)

Attempted: tests.firewall, tests.networking

The following builds were skipped because they don't evaluate on aarch64-linux: tests.containers-restart-networking

Partial log (click to expand)
```
attacker: exit status 0
walled: running command: sync
walled: exit status 0
test script finished in 32.60s
cleaning up
killing attacker (pid 640)
killing walled (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2azm6vy7nyx4ybnhf9bm74i8mvpp47if-vm-test-run-firewall
```
