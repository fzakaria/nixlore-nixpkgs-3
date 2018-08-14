From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Tue, 14 Aug 2018 11:43:43 +0000
Message-ID: <44994.c412844274@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-412844274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44994&attempt_id=2e7eb5b7-459c-4166-92da-d1657ac28f15)

Attempted: tests.nextcloud

Partial log (click to expand)
```
nextcloud: exit status 22
nextcloud: output:
error: command `curl -sSf http://nextcloud/login' did not succeed (exit code 22)
command `curl -sSf http://nextcloud/login' did not succeed (exit code 22)
cleaning up
killing nextcloud (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/3hhral9yc1mia7miz2m8497cppa4bb9m-vm-test-run-nextcloud.drv' failed with exit code 255
error: build of '/nix/store/3hhral9yc1mia7miz2m8497cppa4bb9m-vm-test-run-nextcloud.drv' failed
```
