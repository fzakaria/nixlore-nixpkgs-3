From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: refactor and fix test
Date: Fri, 02 Nov 2018 22:14:54 +0000
Message-ID: <49658.c435524934@nixpkgs.nixlore.dev>
In-Reply-To: <49658@nixpkgs.nixlore.dev>
References: <49658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49658#issuecomment-435524934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49658&attempt_id=8920a3d2-aa31-43d8-bb6c-e1a541dd2040)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: exit status 1
syncing
gitlab: running command: sync
gitlab: exit status 0
test script finished in 1631.42s
cleaning up
killing gitlab (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5rvk09jqv52305n66vzmw779cvk41fc7-vm-test-run-gitlab
```
