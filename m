From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Thu, 02 Aug 2018 20:45:21 +0000
Message-ID: <44127.c410062341@nixpkgs.nixlore.dev>
In-Reply-To: <44127@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#issuecomment-410062341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44127&attempt_id=4f354053-6d6e-4252-b615-09fb0b82b3c2)

Attempted: tests.cfssl

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 59.58s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3ai0zc5074np28x6gbhnb61kaklkj931-vm-test-run-cfssl
```
