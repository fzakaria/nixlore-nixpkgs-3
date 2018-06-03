From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.1 -> 0.10.2
Date: Sun, 03 Jun 2018 08:11:32 +0000
Message-ID: <41405.c394145164@nixpkgs.nixlore.dev>
In-Reply-To: <41405@nixpkgs.nixlore.dev>
References: <41405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41405#issuecomment-394145164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41405&attempt_id=9d15108f-c02c-4c7c-b954-e68d8befb967)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 90.56s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/n4024lmpm05lbp9qg65m4ywz7f82hr7j-vm-test-run-prosody
```
