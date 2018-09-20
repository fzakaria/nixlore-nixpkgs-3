From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking.virtual: prevent non-deterministic failure
Date: Thu, 20 Sep 2018 10:57:34 +0000
Message-ID: <46949.c423140407@nixpkgs.nixlore.dev>
In-Reply-To: <46949@nixpkgs.nixlore.dev>
References: <46949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46949#issuecomment-423140407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46949&attempt_id=617cccaf-8743-46f3-a51d-fc4767f6e90f)

Attempted: tests.networking.scripted.virtual

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 41.25s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vdc0rajgs5lsv1vg5lpfwhri9qaimvr5-vm-test-run-Virtual-Networking-Scripted
```
