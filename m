From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thttpd: 2.27 -> 2.28
Date: Wed, 28 Feb 2018 10:56:18 +0000
Message-ID: <36057.c369203545@nixpkgs.nixlore.dev>
In-Reply-To: <36057@nixpkgs.nixlore.dev>
References: <36057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36057#issuecomment-369203545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36057&attempt_id=b586cec7-e04e-431b-9c4d-76a1c627df2c)

Partial log (click to expand)
```
sm: exit status 1
syncing
sm: running command: sync
sm: exit status 0
test script finished in 238.12s
cleaning up
killing sm (pid 596)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-smokeping.drv-0/vde1.ctl': Directory not empty
/nix/store/pzq6ahschv19rvjfm9ybxxc4zm2gi3h9-vm-test-run-smokeping
```
