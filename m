From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Mon, 25 Jun 2018 12:26:53 +0000
Message-ID: <42536.c399933850@nixpkgs.nixlore.dev>
In-Reply-To: <42536@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#issuecomment-399933850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42536&attempt_id=066cf917-56bb-4f2c-bedb-9336543a8dde)

Attempted: tests.slurm

Partial log (click to expand)
```
cleaning up
killing submit (pid 593)
killing node3 (pid 605)
killing control (pid 617)
killing node1 (pid 629)
killing node2 (pid 641)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/yvs0hvx1hn8s8h3j9vhyw681hgvyb1jg-vm-test-run-slurm.drv' failed with exit code 255
error: build of '/nix/store/yvs0hvx1hn8s8h3j9vhyw681hgvyb1jg-vm-test-run-slurm.drv' failed
```
