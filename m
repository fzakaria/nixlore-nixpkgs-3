From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2 -> 2.3.2.1
Date: Wed, 11 Jul 2018 14:44:17 +0000
Message-ID: <43351.c404195533@nixpkgs.nixlore.dev>
In-Reply-To: <43351@nixpkgs.nixlore.dev>
References: <43351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43351#issuecomment-404195533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43351&attempt_id=f082675b-001a-4c69-a0b9-933e7f47897b)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 29.11s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/p4xwixx33crnbx5v1rhlq61dgqfq6k7q-vm-test-run-dovecot
```
