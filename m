From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs, spl: 0.7.5 -> 0.7.6
Date: Wed, 07 Feb 2018 23:09:41 +0000
Message-ID: <34713.c363942816@nixpkgs.nixlore.dev>
In-Reply-To: <34713@nixpkgs.nixlore.dev>
References: <34713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34713#issuecomment-363942816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34713&attempt_id=4c77eb82-935e-49c7-b52b-a3330bdbe2aa)

Partial log (click to expand)
```
machine: exit status 1
machine: output:
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/ipw8b4xjx5vx1dpiwlx472ssc5j98743-vm-test-run-installer-zfs-root.drv' failed with exit code 255
error: build of '/nix/store/ipw8b4xjx5vx1dpiwlx472ssc5j98743-vm-test-run-installer-zfs-root.drv' failed
```
