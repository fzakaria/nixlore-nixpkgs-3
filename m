From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Thu, 23 Aug 2018 22:03:17 +0000
Message-ID: <44389.c415585670@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-415585670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44389&attempt_id=f449e374-8c93-4201-a811-759913ff43bd)

Attempted: tests.elk.ELK-5, tests.elk.ELK-6

Partial log (click to expand)
```
syncing
one: running command: sync
one: exit status 0
test script finished in 159.73s
cleaning up
killing one (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8mizvwwigf9g8wlrsf4ikzb0j96bb1f3-vm-test-run-ELK-5
/nix/store/4qpnb1k8ssm6mdrhh0wfki6mysinw6p5-vm-test-run-ELK-6
```
