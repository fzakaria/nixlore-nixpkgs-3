From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/hound: fix non-deterministic failure
Date: Fri, 21 Sep 2018 20:40:21 +0000
Message-ID: <47152.c423664220@nixpkgs.nixlore.dev>
In-Reply-To: <47152@nixpkgs.nixlore.dev>
References: <47152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47152#issuecomment-423664220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47152&attempt_id=539a7610-2d6e-4dc3-a8cf-e8c05f15362e)

Attempted: tests.hound

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 21.59s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zd9558lazsp83npmph7cn7ij6lva8bpb-vm-test-run-hound
```
