From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.7 -> 17.11.9-2
Date: Mon, 20 Aug 2018 14:56:03 +0000
Message-ID: <45375.c414345785@nixpkgs.nixlore.dev>
In-Reply-To: <45375@nixpkgs.nixlore.dev>
References: <45375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45375#issuecomment-414345785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45375&attempt_id=09187c5f-a693-4ac2-ad99-c09bb7881499)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 74.66s
cleaning up
killing node3 (pid 597)
killing node2 (pid 609)
killing node1 (pid 621)
killing control (pid 633)
killing submit (pid 645)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/bnp3p8v8mk66jpyw01agcdbjmyjsqkhy-vm-test-run-slurm
```
