From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: remove outdated upgrade code
Date: Wed, 17 Oct 2018 12:14:52 +0000
Message-ID: <48618.c430604345@nixpkgs.nixlore.dev>
In-Reply-To: <48618@nixpkgs.nixlore.dev>
References: <48618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48618#issuecomment-430604345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48618&attempt_id=9fb6d012-a256-478e-a785-931fc34506fa)

Attempted: tests.sudo

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
10 out of 10 tests succeeded
test script finished in 12.81s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i2iqmlk91pkjqrj649l5csxz9pllxxmi-vm-test-run-sudo
```
