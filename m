From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2 -> 2.3.2.1
Date: Wed, 11 Jul 2018 14:44:03 +0000
Message-ID: <43351.c404195449@nixpkgs.nixlore.dev>
In-Reply-To: <43351@nixpkgs.nixlore.dev>
References: <43351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43351#issuecomment-404195449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43351&attempt_id=32dfe5be-19fa-4652-8665-46e0674c7b9d)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 16.97s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/arvmxgwdzl4bm2y780fsv2x9rllig2vr-vm-test-run-dovecot
```
