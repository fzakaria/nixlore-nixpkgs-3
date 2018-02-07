From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.1.14 -> 7.2.2
Date: Wed, 07 Feb 2018 22:56:08 +0000
Message-ID: <34705.c363939655@nixpkgs.nixlore.dev>
In-Reply-To: <34705@nixpkgs.nixlore.dev>
References: <34705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34705#issuecomment-363939655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34705&attempt_id=892e2754-babd-413a-8e85-58787cd70457)

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 173.50s
cleaning up
killing web (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-wordpress.drv-0/vde1.ctl': Directory not empty
/nix/store/q6k3grb27yv01nrs2h6zmjyrq9fwk9vv-vm-test-run-wordpress
```
