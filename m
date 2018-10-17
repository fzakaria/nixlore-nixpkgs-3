From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: remove outdated upgrade code
Date: Wed, 17 Oct 2018 12:05:44 +0000
Message-ID: <48618.c430601770@nixpkgs.nixlore.dev>
In-Reply-To: <48618@nixpkgs.nixlore.dev>
References: <48618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48618#issuecomment-430601770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48618&attempt_id=d4421fe4-7034-4f79-b775-c8f73dec9a3b)

Attempted: tests.sudo

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
10 out of 10 tests succeeded
test script finished in 22.42s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/l0qricjm2fv7lw0ccjrhgil1yr0ra6kz-vm-test-run-sudo
```
