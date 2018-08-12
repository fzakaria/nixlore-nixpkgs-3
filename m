From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 18:23:14 +0000
Message-ID: <44933.c412362019@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412362019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=e255a508-6240-4801-bb23-708af29101f2)

Attempted: tests.borgbackup

Partial log (click to expand)
```
server# [  268.477817] sshd[689]: Server listening on :: port 22.
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing client (pid 600)
killing server (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/mj7ym2xbalb5395kc6hbskabnr218q5i-vm-test-run-borgbackup.drv' failed with exit code 4
error: build of '/nix/store/mj7ym2xbalb5395kc6hbskabnr218q5i-vm-test-run-borgbackup.drv' failed
```
