From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.3.2 -> 2.3.3
Date: Thu, 20 Sep 2018 22:13:37 +0000
Message-ID: <46989.c423351293@nixpkgs.nixlore.dev>
In-Reply-To: <46989@nixpkgs.nixlore.dev>
References: <46989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46989#issuecomment-423351293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46989&attempt_id=c84b1b67-b3e3-4b12-8c2d-eb5bd79cd932)

Attempted: tests.nfs4

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 360.74s
cleaning up
killing server (pid 754)
killing client2 (pid 662)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zwp9jyy1fm87hg9siqr0zw34q9pr04pw-vm-test-run-nfs
```
