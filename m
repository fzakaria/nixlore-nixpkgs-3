From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Wed, 06 Jun 2018 17:37:48 +0000
Message-ID: <40729.c395152707@nixpkgs.nixlore.dev>
In-Reply-To: <40729@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#issuecomment-395152707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40729&attempt_id=d08a71b3-8165-4843-aa97-ceb9bbbcd80f)

Attempted: tests.hydra

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 192.04s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/j8m86imadzfb1mv28qx4p6yw10cvmkfi-vm-test-run-hydra-init-localdb
```
