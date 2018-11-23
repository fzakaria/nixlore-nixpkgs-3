From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Fri, 23 Nov 2018 11:39:15 +0000
Message-ID: <50641.c441219719@nixpkgs.nixlore.dev>
In-Reply-To: <50641@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#issuecomment-441219719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50641&attempt_id=426b7fe2-45c8-4aaf-8741-d72a81cc65d4)

Attempted: nixosTests.firewall

Partial log (click to expand)
```
attacker: exit status 0
walled: running command: sync
walled: exit status 0
test script finished in 28.69s
cleaning up
killing attacker (pid 609)
killing walled (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/49xlikmk07r9km40zvm5k1hkpgzng74v-vm-test-run-firewall
```
