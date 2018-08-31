From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Fri, 31 Aug 2018 17:56:40 +0000
Message-ID: <45154.c417743520@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-417743520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=ea0facff-77ea-42f0-832d-2d38d2a4243f)

Attempted: tests.nfs3

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 279.94s
cleaning up
killing client2 (pid 663)
killing server (pid 739)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/54lbyyzv9iyknqafmlqlvsw13f1lmpc4-vm-test-run-nfs
```
