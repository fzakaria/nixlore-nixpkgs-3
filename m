From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.15 -> 4.16
Date: Wed, 07 Nov 2018 12:16:28 +0000
Message-ID: <49757.c436604608@nixpkgs.nixlore.dev>
In-Reply-To: <49757@nixpkgs.nixlore.dev>
References: <49757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49757#issuecomment-436604608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49757&attempt_id=325eea82-28b7-4c6f-9c73-159e5fb9020a)

Attempted: tests.i3wm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 44.32s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/v30dx4lr2n2311jfl8h4p0xn22yjpvnp-vm-test-run-i3wm
```
