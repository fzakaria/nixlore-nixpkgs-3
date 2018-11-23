From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Fri, 23 Nov 2018 11:57:09 +0000
Message-ID: <50641.c441223143@nixpkgs.nixlore.dev>
In-Reply-To: <50641@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#issuecomment-441223143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50641&attempt_id=bb7ac1cb-131b-488f-935d-e83eaf3b500d)

Attempted: nixosTests.firewall

Partial log (click to expand)
```
walled: exit status 0
attacker: running command: sync
attacker: exit status 0
test script finished in 43.67s
cleaning up
killing walled (pid 631)
killing attacker (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/in6j35xxp1i6h5sf9zgsj3xvv99ln46g-vm-test-run-firewall
```
