From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.7.2 -> 0.8.0
Date: Thu, 08 Nov 2018 19:35:05 +0000
Message-ID: <49929.c437127761@nixpkgs.nixlore.dev>
In-Reply-To: <49929@nixpkgs.nixlore.dev>
References: <49929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49929#issuecomment-437127761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49929&attempt_id=35cf9e52-e67e-40f6-9ab1-6b674cef531b)

Attempted: tests.snapper

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 14.78s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5rgy172z48g78p661a41r2bwyq2fi1fh-vm-test-run-snapper
```
