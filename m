From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.1 -> 0.10.2
Date: Sun, 03 Jun 2018 14:31:48 +0000
Message-ID: <41405.c394166308@nixpkgs.nixlore.dev>
In-Reply-To: <41405@nixpkgs.nixlore.dev>
References: <41405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41405#issuecomment-394166308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41405&attempt_id=b10728db-bae8-4f61-905a-533466cfca15)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 92.59s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b7pk4h369fqrvl26pkgaz3yqj9m2ng29-vm-test-run-prosody
```
