From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.6 -> 2.7.7
Date: Wed, 11 Jul 2018 06:33:04 +0000
Message-ID: <43320.c404060300@nixpkgs.nixlore.dev>
In-Reply-To: <43320@nixpkgs.nixlore.dev>
References: <43320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43320#issuecomment-404060300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43320&attempt_id=ad7b988a-d472-4e4b-919e-5763b72cad9a)

Attempted: tests.udisks2

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 13.88s
cleaning up
killing machine (pid 594)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3sx8idvgq1wy89p3q05pzvyqlvrqkg3a-vm-test-run-udisks2
```
