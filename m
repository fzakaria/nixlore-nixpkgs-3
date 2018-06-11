From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.5 -> 1.1.6
Date: Mon, 11 Jun 2018 16:36:43 +0000
Message-ID: <41845.c396306006@nixpkgs.nixlore.dev>
In-Reply-To: <41845@nixpkgs.nixlore.dev>
References: <41845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41845#issuecomment-396306006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41845&attempt_id=e8d23d68-e792-4885-bf67-8e2ad54e9529)

Attempted: tests.borgbackup

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
3 out of 3 tests succeeded
test script finished in 38.58s
cleaning up
killing client (pid 593)
killing server (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/p794g5fp48iynxgckkac177khkv2y5dz-vm-test-run-borgbackup
```
