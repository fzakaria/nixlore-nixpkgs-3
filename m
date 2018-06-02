From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/slurm: Improve slurm configuration options and features.
Date: Sat, 02 Jun 2018 11:00:57 +0000
Message-ID: <41377.c394078622@nixpkgs.nixlore.dev>
In-Reply-To: <41377@nixpkgs.nixlore.dev>
References: <41377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377#issuecomment-394078622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41377&attempt_id=e8dc3bbd-8017-4283-b8e3-964b6f23ef53)

Attempted: tests.slurm

Partial log (click to expand)
```
test script finished in 27.55s
cleaning up
killing node3 (pid 627)
killing node1 (pid 640)
killing submit (pid 653)
killing node2 (pid 666)
killing control (pid 679)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cxdj3740zzjxw8bq2ks427swihykg7ki-vm-test-run-slurm
```
