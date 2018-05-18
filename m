From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Fri, 18 May 2018 15:17:02 +0000
Message-ID: <40729.c390240488@nixpkgs.nixlore.dev>
In-Reply-To: <40729@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#issuecomment-390240488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40729&attempt_id=961050d3-2e0a-4d02-aed2-131d5c7ff3f2)

Attempted: tests.hydra

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 171.92s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/h5fmmm3jap4y5srpkayi06cg0dv07rhr-vm-test-run-hydra-init-localdb
```
