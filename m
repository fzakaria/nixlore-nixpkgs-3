From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking.virtual: prevent non-deterministic failure
Date: Thu, 20 Sep 2018 11:11:18 +0000
Message-ID: <46949.c423144248@nixpkgs.nixlore.dev>
In-Reply-To: <46949@nixpkgs.nixlore.dev>
References: <46949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46949#issuecomment-423144248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46949&attempt_id=03be24d3-b777-4c19-80a2-5f3b243331c2)

Attempted: tests.networking.networkd.virtual

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 41.75s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i2pf619k31y3w5kim39v5h1g01yi01xd-vm-test-run-Virtual-Networking-Networkd
```
